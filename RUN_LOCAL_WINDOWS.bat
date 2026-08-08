@echo off
cd /d "%~dp0"
echo ============================================
echo  Pacchetto Streamlit: due app disponibili
echo ============================================
echo  1) Archivio Mail Clienti PRO
echo  2) FinancePlus Document Manager PRO
echo ============================================
set /p scelta="Scegli 1 o 2: "

if "%scelta%"=="1" (
    cd Archivio_Mail_Clienti_PRO
    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt
    streamlit run app.py
) else if "%scelta%"=="2" (
    cd FinancePlus_Document_Manager
    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt
    streamlit run app.py
) else (
    echo Scelta non valida.
)
pause
