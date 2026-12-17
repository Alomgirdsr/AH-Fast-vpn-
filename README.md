# MyVPN – ৩ ভার্সন (সব ওপেন সোর্স, বিজ্ঞাপন নেই)
## APK বানানো (কম্পিউটারে কিছু ইনস্টল লাগবে না)
1. github.com এ ফ্রি অ্যাকাউন্ট খুলে নতুন repo বানান (যেমন myvpn)।
2. এই ফোল্ডারের সব ফাইল (.github ফোল্ডারসহ) আপলোড করুন।
3. Actions ট্যাব → একটা workflow বেছে "Run workflow" চাপুন (V1 দিয়ে শুরু করুন)।
4. ১০–২০ মিনিট পর রান শেষ হলে নিচে Artifacts থেকে APK zip ডাউনলোড করুন।
5. ফোনে APK ইনস্টল করুন (Unknown sources অনুমতি দিন)।
নাম বদলাতে workflow ফাইলের APP_NAME / APP_ID বদলান।
## সার্ভার (২০ দেশ)
প্রতিটা দেশে একটা VPS নিন (Vultr, Hetzner, DigitalOcean, Oracle Free Tier ইত্যাদি), তারপর:
  scp server/setup-wireguard.sh root@IP:/root/ && ssh root@IP "bash setup-wireguard.sh Germany"
যে Germany.conf পাবেন সেটা অ্যাপে Import করুন। ২০ দেশ = ২০টা .conf; অ্যাপে ২০টা tunnel যোগ হবে।
## সতর্কতা
upstream রিপোর (WireGuard/Shadowsocks/v2rayNG) আপডেট হলে sed লাইনে সমস্যা হতে পারে;
সেক্ষেত্রে Actions লগের error আমাকে পাঠান, ঠিক করে দেব। এই workflow আমি এখানে রান করে টেস্ট করতে পারিনি।
