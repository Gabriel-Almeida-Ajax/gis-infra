package authorization

#
# Campos "públicos" do pacote auth
#
default allow := false
default permissions := []

#
# Lógica de autorização
#
allow := true if {
    input.user.userId == "4d2f2a33-8fd8-4bb8-8385-79426c0d709b"
}

# exemplo: se allow == true, adiciona permissões
permissions := ["read", "write"] if {
  allow
}

decision := {
  "allow": allow,
  "permissions": permissions,
}