{ ... }:
{
  users.users.fusetim = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keyFiles = [ ./keys/fusetim.pub ];
    initialHashedPassword = "$y$j9T$0e97NOZDR55Bw9Zz0HxPh.$TIKvnAEuV7mSTlf6qJNbSqn6Rb0vPiEfOET8taGh5S/";
  };
}