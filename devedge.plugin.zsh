#!/usr/bin/env zsh
# devedge.zsh - Microsoft Edge launcher for macOS with debugging support

# Add functions directory to fpath
fpath=("${0:A:h}/functions" $fpath)

# Autoload helper functions
autoload -Uz _edge-list-flavors _edge-list-profiles _edge-list-emails

# Initialize completions if not already done
autoload -Uz compinit && compinit -C

# Main edge function
edge() {
    local flavor="" profile="" debug="" edge_app profile_dir
    local -a cmd argv_rest

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --flavor=*)
                flavor="${1#*=}"
                shift
                ;;
            --flavor)
                flavor="$2"
                shift 2
                ;;
            --profile=*)
                profile="${1#*=}"
                shift
                ;;
            --profile)
                profile="$2"
                shift 2
                ;;
            --debug)
                if [[ -n "$2" && "$2" != --* ]]; then
                    debug="$2"
                    shift 2
                else
                    debug="9222"
                    shift
                fi
                ;;
            --debug=*)
                debug="${1#*=}"
                shift
                ;;
            *)
                argv_rest+=("$1")
                shift
                ;;
        esac
    done

    # Find matching Edge flavor
    local -a flavors
    flavors=("${(@f)$(_edge-list-flavors)}")

    if [[ -n "$flavor" ]]; then
        # Find flavor matching the flag
        for v in "${flavors[@]}"; do
            if [[ "$v" == *"$flavor"* || "$v" == "${(L)flavor}" || "${(L)v}" == *"${(L)flavor}"* ]]; then
                edge_app="$v"
                break
            fi
        done
        if [[ -z "$edge_app" ]]; then
            echo "Error: No Edge flavor matching '$flavor' found" >&2
            return 1
        fi
    else
        # Use "plain" Edge (no Canary/Dev/Beta)
        for v in "${flavors[@]}"; do
            if [[ "$v" == "Microsoft Edge" ]]; then
                edge_app="$v"
                break
            fi
        done
        if [[ -z "$edge_app" ]]; then
            echo "Error: Microsoft Edge not found" >&2
            return 1
        fi
    fi

    # Build the command
    cmd=(open -na "/Applications/$edge_app.app" --args)

    # Find matching profile
    if [[ -n "$profile" ]]; then
        local profiles
        profiles=$(_edge-list-profiles)
        profile_dir=$(echo "$profiles" | jq -r --arg email "$profile" --arg flavor "$edge_app" \
            '.[] | select(.email == $email and .edgeFlavor == $flavor) | .profileDirectory' | head -n1)

        if [[ -z "$profile_dir" ]]; then
            echo "Error: No profile matching '$profile' for '$edge_app' found" >&2
            return 1
        fi
    else
        profile_dir="Default"
    fi

    cmd+=(--profile-directory="$profile_dir")

    # Add remote debugging if requested
    if [[ -n "$debug" ]]; then
        cmd+=(--remote-debugging-port="$debug")
    fi

    # Add any remaining arguments
    cmd+=("${argv_rest[@]}")

    # Run the command
    "${cmd[@]}"
}
