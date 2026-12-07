/* ============================================================
   Sahara VPN — crack core + crash-proof mod menu (v7)
   - premium/free prefs written at launch (always cracked)
   - 6s banner, then a fixed gear button (never disappears)
   - every ObjC call guarded; exceptions swallowed (@try/@catch)
   ============================================================ */
typedef signed char BOOL;
typedef unsigned long NSUInteger;
typedef struct { double x, y; } CGPoint;
typedef struct { double width, height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
typedef struct { double top, left, bottom, right; } UIEdgeInsets;
typedef void *id;
typedef void *SEL;
typedef void *Class;
typedef void *IMP;

extern id   objc_getClass(const char *);
extern SEL  sel_registerName(const char *);
extern void *objc_msgSend(void);
extern BOOL class_addMethod(Class, SEL, IMP, const char *);
extern BOOL class_respondsToSelector(Class, SEL);
extern Class objc_allocateClassPair(Class, const char *, unsigned long);
extern void objc_registerClassPair(Class);
extern unsigned long long clock_gettime_nsec_np(unsigned int);

#define C(n)  ((id)objc_getClass(n))
#define S(n)  ((SEL)sel_registerName(n))
#define MSG   ((id(*)(id, SEL))objc_msgSend)
#define MSG1(t,o,m,a)   ((t(*)(id,SEL,id))objc_msgSend)((o),S(m),(id)(a))

static const char *GROUP = "group.free.vpn.secure.turbo.proxy.hotspot.saharavpn";

static double now_ms(void){ return (double)(clock_gettime_nsec_np(1) / 1000000ULL); }
static id str(const char *s){
    if (!s) return 0;
    return ((id(*)(id,SEL,const char*))objc_msgSend)(C("NSString"), S("stringWithUTF8String:"), s);
}
static id num(double d){ return ((id(*)(id,SEL,double))objc_msgSend)(C("NSNumber"), S("numberWithDouble:"), d); }
static id bnum(BOOL b){ return ((id(*)(id,SEL,BOOL))objc_msgSend)(C("NSNumber"), S("numberWithBool:"), b); }
static id rgb(double r,double g,double b,double a){
    return ((id(*)(id,SEL,double,double,double,double))objc_msgSend)(C("UIColor"),
        S("colorWithRed:green:blue:alpha:"), r,g,b,a);
}

/* run block after d seconds on the main run loop (no selectors involved) */
static void after(double d, id blk){
    id nt = C("NSTimer");
    if (nt)
        ((id(*)(id,SEL,double,BOOL,id))objc_msgSend)(nt,
            S("scheduledTimerWithTimeInterval:repeats:block:"), d, (BOOL)0, blk);
}

static int   g_on = 1;
static int   g_tries = 0;
static id    g_btn = 0, g_banner = 0, g_target = 0;
static Class g_target_cls = 0;

/* ------------------------- prefs (the actual crack) ------------------------- */
static void write_prefs(BOOL on){
    @try {
        id std = MSG(C("NSUserDefaults"), S("standardUserDefaults"));
        id grp = ((id(*)(id,SEL,id))objc_msgSend)(
                    ((id(*)(id,SEL))objc_msgSend)(C("NSUserDefaults"), S("alloc")),
                    S("initWithSuiteName:"), str(GROUP));
        id st[2] = { std, grp };
        const char *keys[8] = {
            "premium_temp_expiry_ms","free_time_used_ms","free_time_bonus_ms",
            "premium_ad_grants_count","premium_ad_grants_date",
            "isPremium","premium","premium_active"
        };
        double exp = now_ms() + 631152000000.0;      /* ~20 years */
        for (int i = 0; i < 2; i++){
            if (!st[i]) continue;
            for (int k = 0; k < 8; k++){
                char k1[96], k2[96];
                __builtin_snprintf(k1, sizeof k1, "%s", keys[k]);
                __builtin_snprintf(k2, sizeof k2, "flutter.%s", keys[k]);
                id v;
                if      (k == 0) v = num(on ? exp : 0.0);
                else if (k == 1) v = num(0.0);
                else if (k == 2) v = num(on ? 631152000000.0 : 0.0);
                else if (k == 3) v = num(9999.0);
                else if (k == 4) v = str("2099-01-01");
                else             v = bnum(on);
                ((void(*)(id,SEL,id,id))objc_msgSend)(st[i], S("setObject:forKey:"), v, str(k1));
                ((void(*)(id,SEL,id,id))objc_msgSend)(st[i], S("setObject:forKey:"), v, str(k2));
            }
            ((BOOL(*)(id,SEL))objc_msgSend)(st[i], S("synchronize"));
        }
    } @catch (id e) { (void)e; }
}

/* ------------------------------- windows -------------------------------- */
static id key_window(void){
    @try {
        id app = C("UIApplication") ? MSG(C("UIApplication"), S("sharedApplication")) : 0;
        if (!app) return 0;
        id scenes = ((id(*)(id,SEL))objc_msgSend)(app, S("connectedScenes"));
        if (scenes){
            id arr = ((id(*)(id,SEL))objc_msgSend)(scenes, S("allObjects"));
            NSUInteger n = arr ? ((NSUInteger(*)(id,SEL))objc_msgSend)(arr, S("count")) : 0;
            for (NSUInteger i = 0; i < n; i++){
                id sc = ((id(*)(id,SEL,NSUInteger))objc_msgSend)(arr, S("objectAtIndex:"), i);
                id wins = ((id(*)(id,SEL))objc_msgSend)(sc, S("windows"));
                NSUInteger k = wins ? ((NSUInteger(*)(id,SEL))objc_msgSend)(wins, S("count")) : 0;
                for (NSUInteger j = 0; j < k; j++){
                    id w = ((id(*)(id,SEL,NSUInteger))objc_msgSend)(wins, S("objectAtIndex:"), j);
                    if (((BOOL(*)(id,SEL))objc_msgSend)(w, S("isKeyWindow"))) return w;
                }
            }
        }
        id wins = ((id(*)(id,SEL))objc_msgSend)(app, S("windows"));
        NSUInteger k = wins ? ((NSUInteger(*)(id,SEL))objc_msgSend)(wins, S("count")) : 0;
        if (k) return ((id(*)(id,SEL,NSUInteger))objc_msgSend)(wins, S("objectAtIndex:"), k - 1);
    } @catch (id e) { (void)e; }
    return 0;
}
static id top_vc(void){
    @try {
        id w = key_window(); if (!w) return 0;
        id vc = ((id(*)(id,SEL))objc_msgSend)(w, S("rootViewController"));
        int g = 0;
        while (vc && g++ < 10){
            id p = ((id(*)(id,SEL))objc_msgSend)(vc, S("presentedViewController"));
            if (!p) break;
            vc = p;
        }
        return vc;
    } @catch (id e) { (void)e; }
    return 0;
}

/* ------------------------------ toast/banner ------------------------------ */
static void toast(const char *text, double dur){
    @try {
        id w = key_window();
        if (!w) return;
        CGRect b = ((CGRect(*)(id,SEL))objc_msgSend)(w, S("bounds"));
        UIEdgeInsets ins = ((UIEdgeInsets(*)(id,SEL))objc_msgSend)(w, S("safeAreaInsets"));
        double bw = b.size.width - 40.0;
        if (bw > 360.0) bw = 360.0;
        if (bw < 140.0) bw = b.size.width - 24.0;
        id lbl = ((id(*)(id,SEL,CGRect))objc_msgSend)(
                    ((id(*)(id,SEL))objc_msgSend)(C("UILabel"), S("alloc")),
                    S("initWithFrame:"),
                    (CGRect){{(b.size.width - bw) / 2.0, ins.top + 12.0}, {bw, 44.0}});
        if (!lbl) return;
        MSG1(void, lbl, "setText:", str(text));
        MSG1(void, lbl, "setTextColor:", rgb(1,1,1,1));
        MSG1(void, lbl, "setFont:", ((id(*)(id,SEL,double))objc_msgSend)(C("UIFont"), S("boldSystemFontOfSize:"), 15.0));
        ((void(*)(id,SEL,long))objc_msgSend)(lbl, S("setTextAlignment:"), 1);
        MSG1(void, lbl, "setBackgroundColor:", rgb(0.10,0.62,0.34,0.96));
        ((void(*)(id,SEL,double))objc_msgSend)(((id(*)(id,SEL))objc_msgSend)(lbl, S("layer")), S("setCornerRadius:"), 22.0);
        ((void(*)(id,SEL,BOOL))objc_msgSend)(lbl, S("setClipsToBounds:"), 1);
        ((void(*)(id,SEL,BOOL))objc_msgSend)(lbl, S("setUserInteractionEnabled:"), 0);
        ((void(*)(id,SEL,long))objc_msgSend)(lbl, S("setNumberOfLines:"), 2);
        MSG1(void, w, "addSubview:", lbl);

        g_banner = lbl;
        double fadeAt = dur;
        after(fadeAt, ^{
            @try {
                id bl = g_banner;
                if (!bl) return;
                ((void(*)(id,SEL,double))objc_msgSend)(bl, S("setAlpha:"), 0.0);
                after(0.45, ^{ id b2 = g_banner; if (b2) ((void(*)(id,SEL))objc_msgSend)(b2, S("removeFromSuperview")); });
            } @catch (id e) { (void)e; }
        });
    } @catch (id e) { (void)e; }
}

/* -------------------------------- menu ---------------------------------- */
static void show_menu(void){
    @try {
        id vc = top_vc();
        if (!vc) { toast("افتح الشاشة ثم اضغط ⚙", 2.5); return; }
        id a = ((id(*)(id,SEL,id,id,long))objc_msgSend)(C("UIAlertController"),
                S("alertControllerWithTitle:message:preferredStyle:"),
                str("Sahara VPN — كراك"),
                str(g_on ? "الحالة: مكرّك ✓\nكل الميزات مفتوحة ومجانية" : "الحالة: موقوف"),
                1);
        if (!a){              /* fallback: no alert support, just toggle */
            g_on = 1; write_prefs(1); toast("تم التفعيل ✓", 2.0); return;
        }
        id a1 = ((id(*)(id,SEL,id,long,id))objc_msgSend)(C("UIAlertAction"),
                S("actionWithTitle:style:handler:"), str("تفعيل المميز ✓"), 0,
                ^(id x){ (void)x; g_on = 1; write_prefs(1); toast("تم التفعيل ✓ المميز شغّال", 2.5); });
        id a2 = ((id(*)(id,SEL,id,long,id))objc_msgSend)(C("UIAlertAction"),
                S("actionWithTitle:style:handler:"), str("إيقاف المميز"), 0,
                ^(id x){ (void)x; g_on = 0; write_prefs(0); toast("تم الإيقاف", 2.0); });
        id a3 = ((id(*)(id,SEL,id,long,id))objc_msgSend)(C("UIAlertAction"),
                S("actionWithTitle:style:handler:"), str("إغلاق"), 1, (id)0);
        if (a1) MSG1(void, a, "addAction:", a1);
        if (a2) MSG1(void, a, "addAction:", a2);
        if (a3) MSG1(void, a, "addAction:", a3);
        ((void(*)(id,SEL,id,BOOL,id,id))objc_msgSend)(vc,
            S("presentViewController:animated:completion:"), a, 1, (id)0, (id)0);
    } @catch (id e) {
        (void)e;
        toast("تعذّر فتح القائمة", 2.0);
    }
}
static void menu_tapped(id self, SEL _cmd, id sender){
    (void)self; (void)_cmd; (void)sender;
    show_menu();
}

static void ensure_target(void){
    if (g_target) return;
    @try {
        Class base = C("NSObject");
        if (!base) return;
        Class cls = C("SaharaModTarget");
        if (!cls){
            cls = objc_allocateClassPair(base, "SaharaModTarget", 0);
            if (cls){
                class_addMethod(cls, S("saharaMenuTapped:"), (IMP)menu_tapped, "v@:@");
                objc_registerClassPair(cls);
            }
        }
        g_target_cls = cls;
        if (cls) g_target = ((id(*)(id,SEL))objc_msgSend)(
                        ((id(*)(id,SEL))objc_msgSend)((id)cls, S("alloc")), S("init"));
    } @catch (id e) { (void)e; }
}

/* keep the gear floating on top, forever */
static void pin_button(void){
    @try {
        id w = key_window();
        if (!w || !g_btn) return;
        CGRect b = ((CGRect(*)(id,SEL))objc_msgSend)(w, S("bounds"));
        UIEdgeInsets ins = ((UIEdgeInsets(*)(id,SEL))objc_msgSend)(w, S("safeAreaInsets"));
        ((void(*)(id,SEL,CGRect))objc_msgSend)(g_btn, S("setFrame:"),
            (CGRect){{b.size.width - 62.0, ins.top + 14.0}, {46.0, 46.0}});
        id sup = ((id(*)(id,SEL))objc_msgSend)(g_btn, S("superview"));
        if (sup != w){
            MSG1(void, w, "addSubview:", g_btn);
        } else {
            MSG1(void, w, "bringSubviewToFront:", g_btn);
        }
    } @catch (id e) { (void)e; }
}

static void make_button(void){
    @try {
        id w = key_window();
        if (!w){
            if (g_tries++ < 80) after(0.5, ^{ make_button(); });
            return;
        }
        g_tries = 0;
        ensure_target();
        if (!g_btn){
            id bt = ((id(*)(id,SEL,long))objc_msgSend)(C("UIButton"), S("buttonWithType:"), 1);
            if (!bt) return;
            ((void(*)(id,SEL,id,long))objc_msgSend)(bt, S("setTitle:forState:"), str("⚙"), 0);
            MSG1(void, bt, "setTitleColor:", rgb(1,1,1,1));
            MSG1(void, bt, "setBackgroundColor:", rgb(0.10,0.45,0.95,0.96));
            ((void(*)(id,SEL,double))objc_msgSend)(((id(*)(id,SEL))objc_msgSend)(bt, S("layer")), S("setCornerRadius:"), 23.0);
            ((void(*)(id,SEL,BOOL))objc_msgSend)(bt, S("setClipsToBounds:"), 1);
            MSG1(void, bt, "setAdjustsImageWhenHighlighted:", (id)0);
            ((void(*)(id,SEL,double))objc_msgSend)(bt, S("setAlpha:"), 0.97);

            BOOL wired = 0;
            if (g_target && g_target_cls && class_respondsToSelector(g_target_cls, S("saharaMenuTapped:"))){
                ((void(*)(id,SEL,id,SEL,long))objc_msgSend)(bt,
                    S("addTarget:action:forControlEvents:"), g_target, S("saharaMenuTapped:"), 64);
                wired = 1;
            }
            if (!wired && C("UIAction")){   /* iOS 14+ block-based fallback */
                id act = ((id(*)(id,SEL,id))objc_msgSend)(C("UIAction"),
                    S("actionWithHandler:"), ^(id x){ (void)x; show_menu(); });
                if (act)
                    ((void(*)(id,SEL,id,long))objc_msgSend)(bt, S("addAction:forControlEvents:"), act, 64);
            }
            g_btn = bt;
        }
        pin_button();
        after(2.0, ^{ pin_button(); });
        after(4.0, ^{ pin_button(); });
    } @catch (id e) { (void)e; }
}

/* ------------------------------- entry ---------------------------------- */
__attribute__((constructor)) static void mod_init(void){
    @try {
        write_prefs(1);                 /* cracked from the first second */
        after(1.0, ^{
            toast("تم التكريك بواسطتي agentsii", 6.0);
            after(6.2, ^{ make_button(); });
        });
    } @catch (id e) { (void)e; }
}
