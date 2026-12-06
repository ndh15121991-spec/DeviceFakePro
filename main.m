#import <UIKit/UIKit.h>
@interface Lab : UIViewController
@property UISegmentedControl *models;
@property UITextField *version;
@property UILabel *status;
@end
@implementation Lab
- (void)viewDidLoad {
 [super viewDidLoad]; self.view.backgroundColor=UIColor.systemBackgroundColor;
 UIStackView *s=[UIStackView new]; s.axis=UILayoutConstraintAxisVertical; s.spacing=20; s.translatesAutoresizingMaskIntoConstraints=NO; [self.view addSubview:s];
 [NSLayoutConstraint activateConstraints:@[[s.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:24],[s.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],[s.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20]]];
 UILabel *title=[UILabel new]; title.text=@"DeviceFake Pro"; title.font=[UIFont boldSystemFontOfSize:28]; [s addArrangedSubview:title];
 UILabel *note=[UILabel new]; note.numberOfLines=0; note.text=@"Profile kiểm thử cục bộ • Pro Max\nKhông thay đổi nhận dạng hệ thống."; [s addArrangedSubview:note];
 self.models=[[UISegmentedControl alloc] initWithItems:@[@"13",@"14",@"15",@"16",@"17"]]; self.models.selectedSegmentIndex=0; [s addArrangedSubview:self.models];
 self.version=[UITextField new]; self.version.borderStyle=UITextBorderStyleRoundedRect; self.version.placeholder=@"iOS mô phỏng, ví dụ 18.5"; self.version.text=@"18.5"; [s addArrangedSubview:self.version];
 NSDictionary *p=[[NSUserDefaults standardUserDefaults] dictionaryForKey:@"profile"]; if(p){ NSInteger i=[p[@"index"] integerValue]; if(i>=0 && i<5) self.models.selectedSegmentIndex=i; self.version.text=p[@"ios"]; }
 for(NSArray *item in @[@[@"Lưu profile",@"save"],@[@"Xuất JSON",@"exportProfile"],@[@"Khôi phục mặc định",@"reset"]]) { UIButton *b=[UIButton buttonWithType:UIButtonTypeSystem]; [b setTitle:item[0] forState:UIControlStateNormal]; [b addTarget:self action:NSSelectorFromString(item[1]) forControlEvents:UIControlEventTouchUpInside]; [s addArrangedSubview:b]; }
 self.status=[UILabel new]; self.status.numberOfLines=0; [s addArrangedSubview:self.status];
}
- (NSDictionary *)profile { NSInteger i=self.models.selectedSegmentIndex; return @{@"index":@(i),@"model":[NSString stringWithFormat:@"iPhone %ld Pro Max",(long)i+13],@"ios":self.version.text?:@"",@"scope":@"local-test-fixture"}; }
- (void)save { [[NSUserDefaults standardUserDefaults] setObject:[self profile] forKey:@"profile"]; self.status.text=@"Đã lưu profile cục bộ."; }
- (void)exportProfile { NSData *d=[NSJSONSerialization dataWithJSONObject:[self profile] options:NSJSONWritingPrettyPrinted error:nil]; NSString *json=[[NSString alloc] initWithData:d encoding:NSUTF8StringEncoding]; UIActivityViewController *a=[[UIActivityViewController alloc] initWithActivityItems:@[json] applicationActivities:nil]; a.popoverPresentationController.sourceView=self.view; [self presentViewController:a animated:YES completion:nil]; }
- (void)reset { [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"profile"]; self.models.selectedSegmentIndex=0; self.version.text=@"18.5"; self.status.text=@"Đã đặt lại profile."; }
@end
@interface Delegate : UIResponder <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@end
@implementation Delegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)options { self.window=[[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds]; self.window.rootViewController=[Lab new]; [self.window makeKeyAndVisible]; return YES; }
@end
int main(int argc,char **argv){ @autoreleasepool { return UIApplicationMain(argc,argv,nil,NSStringFromClass(Delegate.class)); } }
