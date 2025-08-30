@echo off
echo MongoDB Atlas Environment Setup
echo.
echo Please enter your MongoDB Atlas connection string:
echo (Format: mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/e-learning-db?retryWrites=true&w=majority)
echo.
set /p MONGODB_URI="Enter connection string: "
echo.
echo Setting environment variable...
setx MONGODB_URI "%MONGODB_URI%"
echo.
echo Environment variable set successfully!
echo Please restart your terminal/command prompt for changes to take effect.
echo.
pause
