# To learn more about how to use Nix to configure your environment
# see: https://firebase.google.com/docs/studio/customize-workspace
{ pkgs, ... }: {
  # Which nixpkgs channel to use.
  channel = "stable-24.05"; # or "unstable"
  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.jdk21
    pkgs.unzip
    pkgs.git # Ajout de Git
  ];
  # Sets environment variables in the workspace
  env = {};
  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "Dart-Code.flutter"
      "Dart-Code.dart-code"
    ];
    workspace = {
      # Runs when a workspace is first created with this \`dev.nix\` file
      onCreate = { };
      # To run something each time the workspace is (re)started, use the \`onStart\` hook
    };
    # Enable previews and customize configuration
    previews = {
      enable = true;
      previews = {
        web = {
          # The command to run to start the server
          command = [ "flutter" "run" "-d" "web-server" "--web-port" "$PORT" ];
          # The port to expose on the preview
          port = 9090;
          # What to do when the server on \`port\` is listening
          # see: https://www.jetify.com/devbox/docs/configuration/devbox_json_reference/#onchange
          manager = "flutter";
        };
      };
    };
  };
}
