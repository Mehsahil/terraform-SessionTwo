I've not added terraform key for both public and private on github from security POV.

instead, we can make use of cmd :ssh-keygen to generate keypair and then name it and leave other two options of password (simply press "enter")

once this is done, we would get our key pair for private and public, which our terraform will make use while creating ec2 resource.
