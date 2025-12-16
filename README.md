Shortcuts for Creating, Building, Running and Cleaning ARM Assembly files.
Created for Arch Linux (WSL also works fine)
Pull repo and move files to bin folder them make executable (chmod +x arm64-####)

----------------------------------------------------------------------------------

You can also create aliases for quicker executions. 
echo "alias asm='arm64'" >> ~/.bashrc
echo "alias asmb='arm64-build'" >> ~/.bashrc |
echo "alias asmr='arm64-run'" >> ~/.bashrc |
echo "alias asmc='arm64-clean'" >> ~/.bashrc |
echo "alias asmn='arm64-new'" >> ~/.bashrc |
source ~/.bashrc

