ctx() {
  local c n
  c=$(kubectl config current-context 2>/dev/null)
  n=$(kubectl config view --minify \
      -o jsonpath='{..namespace}' 2>/dev/null)
  echo "$c/${n:-default}"
}
