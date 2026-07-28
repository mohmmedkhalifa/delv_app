"use strict";
var __esDecorate = (this && this.__esDecorate) || function (ctor, descriptorIn, decorators, contextIn, initializers, extraInitializers) {
    function accept(f) { if (f !== void 0 && typeof f !== "function") throw new TypeError("Function expected"); return f; }
    var kind = contextIn.kind, key = kind === "getter" ? "get" : kind === "setter" ? "set" : "value";
    var target = !descriptorIn && ctor ? contextIn["static"] ? ctor : ctor.prototype : null;
    var descriptor = descriptorIn || (target ? Object.getOwnPropertyDescriptor(target, contextIn.name) : {});
    var _, done = false;
    for (var i = decorators.length - 1; i >= 0; i--) {
        var context = {};
        for (var p in contextIn) context[p] = p === "access" ? {} : contextIn[p];
        for (var p in contextIn.access) context.access[p] = contextIn.access[p];
        context.addInitializer = function (f) { if (done) throw new TypeError("Cannot add initializers after decoration has completed"); extraInitializers.push(accept(f || null)); };
        var result = (0, decorators[i])(kind === "accessor" ? { get: descriptor.get, set: descriptor.set } : descriptor[key], context);
        if (kind === "accessor") {
            if (result === void 0) continue;
            if (result === null || typeof result !== "object") throw new TypeError("Object expected");
            if (_ = accept(result.get)) descriptor.get = _;
            if (_ = accept(result.set)) descriptor.set = _;
            if (_ = accept(result.init)) initializers.unshift(_);
        }
        else if (_ = accept(result)) {
            if (kind === "field") initializers.unshift(_);
            else descriptor[key] = _;
        }
    }
    if (target) Object.defineProperty(target, contextIn.name, descriptor);
    done = true;
};
var __runInitializers = (this && this.__runInitializers) || function (thisArg, initializers, value) {
    var useValue = arguments.length > 2;
    for (var i = 0; i < initializers.length; i++) {
        value = useValue ? initializers[i].call(thisArg, value) : initializers[i].call(thisArg);
    }
    return useValue ? value : void 0;
};
var __setFunctionName = (this && this.__setFunctionName) || function (f, name, prefix) {
    if (typeof name === "symbol") name = name.description ? "[".concat(name.description, "]") : "";
    return Object.defineProperty(f, "name", { configurable: true, value: prefix ? "".concat(prefix, " ", name) : name });
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.AppModule = void 0;
var common_1 = require("@nestjs/common");
var config_1 = require("@nestjs/config");
var typeorm_1 = require("@nestjs/typeorm");
var core_1 = require("@nestjs/core");
var auth_module_1 = require("./modules/auth/auth.module");
var user_module_1 = require("./modules/user/user.module");
var captain_module_1 = require("./modules/captain/captain.module");
var subscription_module_1 = require("./modules/subscription/subscription.module");
var order_module_1 = require("./modules/order/order.module");
var chat_module_1 = require("./modules/chat/chat.module");
var complaint_module_1 = require("./modules/complaint/complaint.module");
var notification_module_1 = require("./modules/notification/notification.module");
var admin_module_1 = require("./modules/admin/admin.module");
var auth_guard_1 = require("@common/guards/auth.guard");
var roles_guard_1 = require("@common/guards/roles.guard");
var transform_interceptor_1 = require("@common/interceptors/transform.interceptor");
var logging_interceptor_1 = require("@common/interceptors/logging.interceptor");
var jwt_1 = require("@nestjs/jwt");
var AppModule = function () {
    var _classDecorators = [(0, common_1.Module)({
            imports: [
                config_1.ConfigModule.forRoot({
                    isGlobal: true,
                    envFilePath: ['.env', '.env.development', '.env.production'],
                    cache: true,
                }),
                typeorm_1.TypeOrmModule.forRootAsync({
                    imports: [config_1.ConfigModule],
                    useFactory: function (configService) { return ({
                        type: 'postgres',
                        host: configService.get('DATABASE_HOST', 'localhost'),
                        port: configService.get('DATABASE_PORT', 5432),
                        username: configService.get('DATABASE_USERNAME', 'postgres'),
                        password: configService.get('DATABASE_PASSWORD', 'postgres'),
                        database: configService.get('DATABASE_NAME', 'delv_platform_db'),
                        entities: [__dirname + '/**/*.entity{.ts,.js}'],
                        synchronize: configService.get('NODE_ENV') === 'development',
                        logging: configService.get('LOG_LEVEL') === 'debug',
                        ssl: configService.get('NODE_ENV') === 'production' ? { rejectUnauthorized: false } : false,
                        extra: {
                            max: 20,
                            idleTimeoutMillis: 30000,
                            connectionTimeoutMillis: 2000,
                        },
                    }); },
                    inject: [config_1.ConfigService],
                }),
                jwt_1.JwtModule.registerAsync({
                    imports: [config_1.ConfigModule],
                    useFactory: function (configService) { return ({
                        secret: configService.get('JWT_SECRET', 'your-secret-key'),
                        signOptions: { expiresIn: configService.get('JWT_EXPIRATION', '7d') },
                    }); },
                    inject: [config_1.ConfigService],
                }),
                auth_module_1.AuthModule,
                user_module_1.UserModule,
                captain_module_1.CaptainModule,
                subscription_module_1.SubscriptionModule,
                order_module_1.OrderModule,
                chat_module_1.ChatModule,
                complaint_module_1.ComplaintModule,
                notification_module_1.NotificationModule,
                admin_module_1.AdminModule,
            ],
            providers: [
                {
                    provide: core_1.APP_GUARD,
                    useClass: auth_guard_1.AuthGuard,
                },
                {
                    provide: core_1.APP_GUARD,
                    useClass: roles_guard_1.RolesGuard,
                },
                {
                    provide: core_1.APP_INTERCEPTOR,
                    useClass: transform_interceptor_1.TransformInterceptor,
                },
                {
                    provide: core_1.APP_INTERCEPTOR,
                    useClass: logging_interceptor_1.LoggingInterceptor,
                },
            ],
        })];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var AppModule = _classThis = /** @class */ (function () {
        function AppModule_1() {
        }
        return AppModule_1;
    }());
    __setFunctionName(_classThis, "AppModule");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        AppModule = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return AppModule = _classThis;
}();
exports.AppModule = AppModule;
