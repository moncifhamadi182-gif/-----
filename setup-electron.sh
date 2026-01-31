#!/bin/bash
# setup-electron.sh
# Script لتشغيل التطبيق على أنظمة Linux/Mac

# الألوان
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}============================================${NC}"
echo -e "${YELLOW}تطبيق دليل رمضان اليومي - Electron Setup${NC}"
echo -e "${YELLOW}============================================${NC}"
echo ""

# التحقق من Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}[ERROR]${NC} Node.js لم يتم العثور عليه!"
    echo ""
    echo "يرجى تثبيت Node.js من: https://nodejs.org/"
    exit 1
fi

echo -e "${GREEN}[OK]${NC} Node.js تم العثور عليه"
node --version
npm --version

echo ""
echo "جاري تثبيت المكتبات..."
npm install

if [ $? -ne 0 ]; then
    echo -e "${RED}[ERROR]${NC} فشل تثبيت المكتبات"
    exit 1
fi

echo -e "${GREEN}[OK]${NC} تم تثبيت المكتبات بنجاح"
echo ""
echo "اختر أحد الخيارات:"
echo "1. تشغيل في بيئة التطوير (npm run electron-dev)"
echo "2. بناء التطبيق النهائي (npm run build-electron)"
echo "3. الخروج"
echo ""
read -p "اختر رقماً (1/2/3): " choice

case $choice in
  1)
    echo ""
    echo "جاري بدء التطبيق في بيئة التطوير..."
    npm run electron-dev
    ;;
  2)
    echo ""
    echo "جاري بناء التطبيق..."
    npm run build-electron
    echo -e "${GREEN}[OK]${NC} تم البناء بنجاح"
    echo "يمكنك تشغيل التطبيق من المجلد dist-electron"
    ;;
  3)
    echo "الخروج..."
    exit 0
    ;;
  *)
    echo -e "${RED}[ERROR]${NC} اختيار غير صحيح"
    exit 1
    ;;
esac
