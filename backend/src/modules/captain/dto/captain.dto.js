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
Object.defineProperty(exports, "__esModule", { value: true });
exports.SubscriptionPaymentDto = exports.CaptainLoginDto = exports.CaptainStatusDto = exports.FreezeCaptainDto = exports.ChangeCaptainPasswordDto = exports.UpdateCaptainDto = exports.CreateCaptainDto = void 0;
var class_validator_1 = require("class-validator");
var swagger_1 = require("@nestjs/swagger");
var CreateCaptainDto = function () {
    var _a;
    var _fullName_decorators;
    var _fullName_initializers = [];
    var _fullName_extraInitializers = [];
    var _nationalId_decorators;
    var _nationalId_initializers = [];
    var _nationalId_extraInitializers = [];
    var _nationalIdImage_decorators;
    var _nationalIdImage_initializers = [];
    var _nationalIdImage_extraInitializers = [];
    var _phone_decorators;
    var _phone_initializers = [];
    var _phone_extraInitializers = [];
    var _email_decorators;
    var _email_initializers = [];
    var _email_extraInitializers = [];
    var _address_decorators;
    var _address_initializers = [];
    var _address_extraInitializers = [];
    var _latitude_decorators;
    var _latitude_initializers = [];
    var _latitude_extraInitializers = [];
    var _longitude_decorators;
    var _longitude_initializers = [];
    var _longitude_extraInitializers = [];
    var _profileImage_decorators;
    var _profileImage_initializers = [];
    var _profileImage_extraInitializers = [];
    var _password_decorators;
    var _password_initializers = [];
    var _password_extraInitializers = [];
    var _vehicleType_decorators;
    var _vehicleType_initializers = [];
    var _vehicleType_extraInitializers = [];
    var _vehicleModel_decorators;
    var _vehicleModel_initializers = [];
    var _vehicleModel_extraInitializers = [];
    var _vehiclePlate_decorators;
    var _vehiclePlate_initializers = [];
    var _vehiclePlate_extraInitializers = [];
    var _vehicleImage_decorators;
    var _vehicleImage_initializers = [];
    var _vehicleImage_extraInitializers = [];
    var _vehicleInformation_decorators;
    var _vehicleInformation_initializers = [];
    var _vehicleInformation_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CreateCaptainDto() {
                this.fullName = __runInitializers(this, _fullName_initializers, void 0);
                this.nationalId = (__runInitializers(this, _fullName_extraInitializers), __runInitializers(this, _nationalId_initializers, void 0));
                this.nationalIdImage = (__runInitializers(this, _nationalId_extraInitializers), __runInitializers(this, _nationalIdImage_initializers, void 0));
                this.phone = (__runInitializers(this, _nationalIdImage_extraInitializers), __runInitializers(this, _phone_initializers, void 0));
                this.email = (__runInitializers(this, _phone_extraInitializers), __runInitializers(this, _email_initializers, void 0));
                this.address = (__runInitializers(this, _email_extraInitializers), __runInitializers(this, _address_initializers, void 0));
                this.latitude = (__runInitializers(this, _address_extraInitializers), __runInitializers(this, _latitude_initializers, void 0));
                this.longitude = (__runInitializers(this, _latitude_extraInitializers), __runInitializers(this, _longitude_initializers, void 0));
                this.profileImage = (__runInitializers(this, _longitude_extraInitializers), __runInitializers(this, _profileImage_initializers, void 0));
                this.password = (__runInitializers(this, _profileImage_extraInitializers), __runInitializers(this, _password_initializers, void 0));
                this.vehicleType = (__runInitializers(this, _password_extraInitializers), __runInitializers(this, _vehicleType_initializers, void 0));
                this.vehicleModel = (__runInitializers(this, _vehicleType_extraInitializers), __runInitializers(this, _vehicleModel_initializers, void 0));
                this.vehiclePlate = (__runInitializers(this, _vehicleModel_extraInitializers), __runInitializers(this, _vehiclePlate_initializers, void 0));
                this.vehicleImage = (__runInitializers(this, _vehiclePlate_extraInitializers), __runInitializers(this, _vehicleImage_initializers, void 0));
                this.vehicleInformation = (__runInitializers(this, _vehicleImage_extraInitializers), __runInitializers(this, _vehicleInformation_initializers, void 0));
                __runInitializers(this, _vehicleInformation_extraInitializers);
            }
            return CreateCaptainDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _fullName_decorators = [(0, swagger_1.ApiProperty)({ description: 'Full name' }), (0, class_validator_1.IsString)(), (0, class_validator_1.MinLength)(2), (0, class_validator_1.MaxLength)(100)];
            _nationalId_decorators = [(0, swagger_1.ApiProperty)({ description: 'National ID' }), (0, class_validator_1.IsString)(), (0, class_validator_1.MinLength)(9), (0, class_validator_1.MaxLength)(14)];
            _nationalIdImage_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'National ID image URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _phone_decorators = [(0, swagger_1.ApiProperty)({ description: 'Phone number' }), (0, class_validator_1.IsString)(), (0, class_validator_1.MinLength)(7), (0, class_validator_1.MaxLength)(20)];
            _email_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Email address' }), (0, class_validator_1.IsEmail)(), (0, class_validator_1.IsOptional)()];
            _address_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Address' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _latitude_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Latitude coordinate' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.IsOptional)()];
            _longitude_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Longitude coordinate' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.IsOptional)()];
            _profileImage_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Profile image URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _password_decorators = [(0, swagger_1.ApiProperty)({ description: 'Password' }), (0, class_validator_1.IsString)(), (0, class_validator_1.MinLength)(6)];
            _vehicleType_decorators = [(0, swagger_1.ApiProperty)({ description: 'Vehicle type', enum: ['MOTORCYCLE', 'CAR', 'TRUCK', 'BICYCLE'] }), (0, class_validator_1.IsEnum)(['MOTORCYCLE', 'CAR', 'TRUCK', 'BICYCLE'])];
            _vehicleModel_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Vehicle model' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehiclePlate_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Vehicle plate number' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehicleImage_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Vehicle image URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehicleInformation_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Additional vehicle information' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _fullName_decorators, { kind: "field", name: "fullName", static: false, private: false, access: { has: function (obj) { return "fullName" in obj; }, get: function (obj) { return obj.fullName; }, set: function (obj, value) { obj.fullName = value; } }, metadata: _metadata }, _fullName_initializers, _fullName_extraInitializers);
            __esDecorate(null, null, _nationalId_decorators, { kind: "field", name: "nationalId", static: false, private: false, access: { has: function (obj) { return "nationalId" in obj; }, get: function (obj) { return obj.nationalId; }, set: function (obj, value) { obj.nationalId = value; } }, metadata: _metadata }, _nationalId_initializers, _nationalId_extraInitializers);
            __esDecorate(null, null, _nationalIdImage_decorators, { kind: "field", name: "nationalIdImage", static: false, private: false, access: { has: function (obj) { return "nationalIdImage" in obj; }, get: function (obj) { return obj.nationalIdImage; }, set: function (obj, value) { obj.nationalIdImage = value; } }, metadata: _metadata }, _nationalIdImage_initializers, _nationalIdImage_extraInitializers);
            __esDecorate(null, null, _phone_decorators, { kind: "field", name: "phone", static: false, private: false, access: { has: function (obj) { return "phone" in obj; }, get: function (obj) { return obj.phone; }, set: function (obj, value) { obj.phone = value; } }, metadata: _metadata }, _phone_initializers, _phone_extraInitializers);
            __esDecorate(null, null, _email_decorators, { kind: "field", name: "email", static: false, private: false, access: { has: function (obj) { return "email" in obj; }, get: function (obj) { return obj.email; }, set: function (obj, value) { obj.email = value; } }, metadata: _metadata }, _email_initializers, _email_extraInitializers);
            __esDecorate(null, null, _address_decorators, { kind: "field", name: "address", static: false, private: false, access: { has: function (obj) { return "address" in obj; }, get: function (obj) { return obj.address; }, set: function (obj, value) { obj.address = value; } }, metadata: _metadata }, _address_initializers, _address_extraInitializers);
            __esDecorate(null, null, _latitude_decorators, { kind: "field", name: "latitude", static: false, private: false, access: { has: function (obj) { return "latitude" in obj; }, get: function (obj) { return obj.latitude; }, set: function (obj, value) { obj.latitude = value; } }, metadata: _metadata }, _latitude_initializers, _latitude_extraInitializers);
            __esDecorate(null, null, _longitude_decorators, { kind: "field", name: "longitude", static: false, private: false, access: { has: function (obj) { return "longitude" in obj; }, get: function (obj) { return obj.longitude; }, set: function (obj, value) { obj.longitude = value; } }, metadata: _metadata }, _longitude_initializers, _longitude_extraInitializers);
            __esDecorate(null, null, _profileImage_decorators, { kind: "field", name: "profileImage", static: false, private: false, access: { has: function (obj) { return "profileImage" in obj; }, get: function (obj) { return obj.profileImage; }, set: function (obj, value) { obj.profileImage = value; } }, metadata: _metadata }, _profileImage_initializers, _profileImage_extraInitializers);
            __esDecorate(null, null, _password_decorators, { kind: "field", name: "password", static: false, private: false, access: { has: function (obj) { return "password" in obj; }, get: function (obj) { return obj.password; }, set: function (obj, value) { obj.password = value; } }, metadata: _metadata }, _password_initializers, _password_extraInitializers);
            __esDecorate(null, null, _vehicleType_decorators, { kind: "field", name: "vehicleType", static: false, private: false, access: { has: function (obj) { return "vehicleType" in obj; }, get: function (obj) { return obj.vehicleType; }, set: function (obj, value) { obj.vehicleType = value; } }, metadata: _metadata }, _vehicleType_initializers, _vehicleType_extraInitializers);
            __esDecorate(null, null, _vehicleModel_decorators, { kind: "field", name: "vehicleModel", static: false, private: false, access: { has: function (obj) { return "vehicleModel" in obj; }, get: function (obj) { return obj.vehicleModel; }, set: function (obj, value) { obj.vehicleModel = value; } }, metadata: _metadata }, _vehicleModel_initializers, _vehicleModel_extraInitializers);
            __esDecorate(null, null, _vehiclePlate_decorators, { kind: "field", name: "vehiclePlate", static: false, private: false, access: { has: function (obj) { return "vehiclePlate" in obj; }, get: function (obj) { return obj.vehiclePlate; }, set: function (obj, value) { obj.vehiclePlate = value; } }, metadata: _metadata }, _vehiclePlate_initializers, _vehiclePlate_extraInitializers);
            __esDecorate(null, null, _vehicleImage_decorators, { kind: "field", name: "vehicleImage", static: false, private: false, access: { has: function (obj) { return "vehicleImage" in obj; }, get: function (obj) { return obj.vehicleImage; }, set: function (obj, value) { obj.vehicleImage = value; } }, metadata: _metadata }, _vehicleImage_initializers, _vehicleImage_extraInitializers);
            __esDecorate(null, null, _vehicleInformation_decorators, { kind: "field", name: "vehicleInformation", static: false, private: false, access: { has: function (obj) { return "vehicleInformation" in obj; }, get: function (obj) { return obj.vehicleInformation; }, set: function (obj, value) { obj.vehicleInformation = value; } }, metadata: _metadata }, _vehicleInformation_initializers, _vehicleInformation_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CreateCaptainDto = CreateCaptainDto;
var UpdateCaptainDto = function () {
    var _a;
    var _fullName_decorators;
    var _fullName_initializers = [];
    var _fullName_extraInitializers = [];
    var _phone_decorators;
    var _phone_initializers = [];
    var _phone_extraInitializers = [];
    var _email_decorators;
    var _email_initializers = [];
    var _email_extraInitializers = [];
    var _address_decorators;
    var _address_initializers = [];
    var _address_extraInitializers = [];
    var _latitude_decorators;
    var _latitude_initializers = [];
    var _latitude_extraInitializers = [];
    var _longitude_decorators;
    var _longitude_initializers = [];
    var _longitude_extraInitializers = [];
    var _profileImage_decorators;
    var _profileImage_initializers = [];
    var _profileImage_extraInitializers = [];
    var _vehicleModel_decorators;
    var _vehicleModel_initializers = [];
    var _vehicleModel_extraInitializers = [];
    var _vehiclePlate_decorators;
    var _vehiclePlate_initializers = [];
    var _vehiclePlate_extraInitializers = [];
    var _vehicleImage_decorators;
    var _vehicleImage_initializers = [];
    var _vehicleImage_extraInitializers = [];
    var _vehicleInformation_decorators;
    var _vehicleInformation_initializers = [];
    var _vehicleInformation_extraInitializers = [];
    var _available_decorators;
    var _available_initializers = [];
    var _available_extraInitializers = [];
    var _commissionRate_decorators;
    var _commissionRate_initializers = [];
    var _commissionRate_extraInitializers = [];
    return _a = /** @class */ (function () {
            function UpdateCaptainDto() {
                this.fullName = __runInitializers(this, _fullName_initializers, void 0);
                this.phone = (__runInitializers(this, _fullName_extraInitializers), __runInitializers(this, _phone_initializers, void 0));
                this.email = (__runInitializers(this, _phone_extraInitializers), __runInitializers(this, _email_initializers, void 0));
                this.address = (__runInitializers(this, _email_extraInitializers), __runInitializers(this, _address_initializers, void 0));
                this.latitude = (__runInitializers(this, _address_extraInitializers), __runInitializers(this, _latitude_initializers, void 0));
                this.longitude = (__runInitializers(this, _latitude_extraInitializers), __runInitializers(this, _longitude_initializers, void 0));
                this.profileImage = (__runInitializers(this, _longitude_extraInitializers), __runInitializers(this, _profileImage_initializers, void 0));
                this.vehicleModel = (__runInitializers(this, _profileImage_extraInitializers), __runInitializers(this, _vehicleModel_initializers, void 0));
                this.vehiclePlate = (__runInitializers(this, _vehicleModel_extraInitializers), __runInitializers(this, _vehiclePlate_initializers, void 0));
                this.vehicleImage = (__runInitializers(this, _vehiclePlate_extraInitializers), __runInitializers(this, _vehicleImage_initializers, void 0));
                this.vehicleInformation = (__runInitializers(this, _vehicleImage_extraInitializers), __runInitializers(this, _vehicleInformation_initializers, void 0));
                this.available = (__runInitializers(this, _vehicleInformation_extraInitializers), __runInitializers(this, _available_initializers, void 0));
                this.commissionRate = (__runInitializers(this, _available_extraInitializers), __runInitializers(this, _commissionRate_initializers, void 0));
                __runInitializers(this, _commissionRate_extraInitializers);
            }
            return UpdateCaptainDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _fullName_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Full name' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _phone_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Phone number' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _email_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Email address' }), (0, class_validator_1.IsEmail)(), (0, class_validator_1.IsOptional)()];
            _address_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Address' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _latitude_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Latitude coordinate' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.IsOptional)()];
            _longitude_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Longitude coordinate' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.IsOptional)()];
            _profileImage_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Profile image URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehicleModel_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Vehicle model' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehiclePlate_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Vehicle plate number' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehicleImage_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Vehicle image URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _vehicleInformation_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Additional vehicle information' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _available_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Available status' }), (0, class_validator_1.IsBoolean)(), (0, class_validator_1.IsOptional)()];
            _commissionRate_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Commission rate (percentage)' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _fullName_decorators, { kind: "field", name: "fullName", static: false, private: false, access: { has: function (obj) { return "fullName" in obj; }, get: function (obj) { return obj.fullName; }, set: function (obj, value) { obj.fullName = value; } }, metadata: _metadata }, _fullName_initializers, _fullName_extraInitializers);
            __esDecorate(null, null, _phone_decorators, { kind: "field", name: "phone", static: false, private: false, access: { has: function (obj) { return "phone" in obj; }, get: function (obj) { return obj.phone; }, set: function (obj, value) { obj.phone = value; } }, metadata: _metadata }, _phone_initializers, _phone_extraInitializers);
            __esDecorate(null, null, _email_decorators, { kind: "field", name: "email", static: false, private: false, access: { has: function (obj) { return "email" in obj; }, get: function (obj) { return obj.email; }, set: function (obj, value) { obj.email = value; } }, metadata: _metadata }, _email_initializers, _email_extraInitializers);
            __esDecorate(null, null, _address_decorators, { kind: "field", name: "address", static: false, private: false, access: { has: function (obj) { return "address" in obj; }, get: function (obj) { return obj.address; }, set: function (obj, value) { obj.address = value; } }, metadata: _metadata }, _address_initializers, _address_extraInitializers);
            __esDecorate(null, null, _latitude_decorators, { kind: "field", name: "latitude", static: false, private: false, access: { has: function (obj) { return "latitude" in obj; }, get: function (obj) { return obj.latitude; }, set: function (obj, value) { obj.latitude = value; } }, metadata: _metadata }, _latitude_initializers, _latitude_extraInitializers);
            __esDecorate(null, null, _longitude_decorators, { kind: "field", name: "longitude", static: false, private: false, access: { has: function (obj) { return "longitude" in obj; }, get: function (obj) { return obj.longitude; }, set: function (obj, value) { obj.longitude = value; } }, metadata: _metadata }, _longitude_initializers, _longitude_extraInitializers);
            __esDecorate(null, null, _profileImage_decorators, { kind: "field", name: "profileImage", static: false, private: false, access: { has: function (obj) { return "profileImage" in obj; }, get: function (obj) { return obj.profileImage; }, set: function (obj, value) { obj.profileImage = value; } }, metadata: _metadata }, _profileImage_initializers, _profileImage_extraInitializers);
            __esDecorate(null, null, _vehicleModel_decorators, { kind: "field", name: "vehicleModel", static: false, private: false, access: { has: function (obj) { return "vehicleModel" in obj; }, get: function (obj) { return obj.vehicleModel; }, set: function (obj, value) { obj.vehicleModel = value; } }, metadata: _metadata }, _vehicleModel_initializers, _vehicleModel_extraInitializers);
            __esDecorate(null, null, _vehiclePlate_decorators, { kind: "field", name: "vehiclePlate", static: false, private: false, access: { has: function (obj) { return "vehiclePlate" in obj; }, get: function (obj) { return obj.vehiclePlate; }, set: function (obj, value) { obj.vehiclePlate = value; } }, metadata: _metadata }, _vehiclePlate_initializers, _vehiclePlate_extraInitializers);
            __esDecorate(null, null, _vehicleImage_decorators, { kind: "field", name: "vehicleImage", static: false, private: false, access: { has: function (obj) { return "vehicleImage" in obj; }, get: function (obj) { return obj.vehicleImage; }, set: function (obj, value) { obj.vehicleImage = value; } }, metadata: _metadata }, _vehicleImage_initializers, _vehicleImage_extraInitializers);
            __esDecorate(null, null, _vehicleInformation_decorators, { kind: "field", name: "vehicleInformation", static: false, private: false, access: { has: function (obj) { return "vehicleInformation" in obj; }, get: function (obj) { return obj.vehicleInformation; }, set: function (obj, value) { obj.vehicleInformation = value; } }, metadata: _metadata }, _vehicleInformation_initializers, _vehicleInformation_extraInitializers);
            __esDecorate(null, null, _available_decorators, { kind: "field", name: "available", static: false, private: false, access: { has: function (obj) { return "available" in obj; }, get: function (obj) { return obj.available; }, set: function (obj, value) { obj.available = value; } }, metadata: _metadata }, _available_initializers, _available_extraInitializers);
            __esDecorate(null, null, _commissionRate_decorators, { kind: "field", name: "commissionRate", static: false, private: false, access: { has: function (obj) { return "commissionRate" in obj; }, get: function (obj) { return obj.commissionRate; }, set: function (obj, value) { obj.commissionRate = value; } }, metadata: _metadata }, _commissionRate_initializers, _commissionRate_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.UpdateCaptainDto = UpdateCaptainDto;
var ChangeCaptainPasswordDto = function () {
    var _a;
    var _oldPassword_decorators;
    var _oldPassword_initializers = [];
    var _oldPassword_extraInitializers = [];
    var _newPassword_decorators;
    var _newPassword_initializers = [];
    var _newPassword_extraInitializers = [];
    return _a = /** @class */ (function () {
            function ChangeCaptainPasswordDto() {
                this.oldPassword = __runInitializers(this, _oldPassword_initializers, void 0);
                this.newPassword = (__runInitializers(this, _oldPassword_extraInitializers), __runInitializers(this, _newPassword_initializers, void 0));
                __runInitializers(this, _newPassword_extraInitializers);
            }
            return ChangeCaptainPasswordDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _oldPassword_decorators = [(0, swagger_1.ApiProperty)({ description: 'Current password' }), (0, class_validator_1.IsString)()];
            _newPassword_decorators = [(0, swagger_1.ApiProperty)({ description: 'New password' }), (0, class_validator_1.IsString)(), (0, class_validator_1.MinLength)(6)];
            __esDecorate(null, null, _oldPassword_decorators, { kind: "field", name: "oldPassword", static: false, private: false, access: { has: function (obj) { return "oldPassword" in obj; }, get: function (obj) { return obj.oldPassword; }, set: function (obj, value) { obj.oldPassword = value; } }, metadata: _metadata }, _oldPassword_initializers, _oldPassword_extraInitializers);
            __esDecorate(null, null, _newPassword_decorators, { kind: "field", name: "newPassword", static: false, private: false, access: { has: function (obj) { return "newPassword" in obj; }, get: function (obj) { return obj.newPassword; }, set: function (obj, value) { obj.newPassword = value; } }, metadata: _metadata }, _newPassword_initializers, _newPassword_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.ChangeCaptainPasswordDto = ChangeCaptainPasswordDto;
var FreezeCaptainDto = function () {
    var _a;
    var _reason_decorators;
    var _reason_initializers = [];
    var _reason_extraInitializers = [];
    var _duration_decorators;
    var _duration_initializers = [];
    var _duration_extraInitializers = [];
    return _a = /** @class */ (function () {
            function FreezeCaptainDto() {
                this.reason = __runInitializers(this, _reason_initializers, void 0);
                this.duration = (__runInitializers(this, _reason_extraInitializers), __runInitializers(this, _duration_initializers, void 0));
                __runInitializers(this, _duration_extraInitializers);
            }
            return FreezeCaptainDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _reason_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Reason for freezing' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _duration_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Freeze duration in days', default: 30 }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _reason_decorators, { kind: "field", name: "reason", static: false, private: false, access: { has: function (obj) { return "reason" in obj; }, get: function (obj) { return obj.reason; }, set: function (obj, value) { obj.reason = value; } }, metadata: _metadata }, _reason_initializers, _reason_extraInitializers);
            __esDecorate(null, null, _duration_decorators, { kind: "field", name: "duration", static: false, private: false, access: { has: function (obj) { return "duration" in obj; }, get: function (obj) { return obj.duration; }, set: function (obj, value) { obj.duration = value; } }, metadata: _metadata }, _duration_initializers, _duration_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.FreezeCaptainDto = FreezeCaptainDto;
var CaptainStatusDto = function () {
    var _a;
    var _status_decorators;
    var _status_initializers = [];
    var _status_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CaptainStatusDto() {
                this.status = __runInitializers(this, _status_initializers, void 0);
                __runInitializers(this, _status_extraInitializers);
            }
            return CaptainStatusDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _status_decorators = [(0, swagger_1.ApiProperty)({ description: 'Status' }), (0, class_validator_1.IsEnum)(['pending', 'approved', 'rejected', 'frozen', 'busy', 'offline'])];
            __esDecorate(null, null, _status_decorators, { kind: "field", name: "status", static: false, private: false, access: { has: function (obj) { return "status" in obj; }, get: function (obj) { return obj.status; }, set: function (obj, value) { obj.status = value; } }, metadata: _metadata }, _status_initializers, _status_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CaptainStatusDto = CaptainStatusDto;
var CaptainLoginDto = function () {
    var _a;
    var _phone_decorators;
    var _phone_initializers = [];
    var _phone_extraInitializers = [];
    var _password_decorators;
    var _password_initializers = [];
    var _password_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CaptainLoginDto() {
                this.phone = __runInitializers(this, _phone_initializers, void 0);
                this.password = (__runInitializers(this, _phone_extraInitializers), __runInitializers(this, _password_initializers, void 0));
                __runInitializers(this, _password_extraInitializers);
            }
            return CaptainLoginDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _phone_decorators = [(0, swagger_1.ApiProperty)({ description: 'Phone number' }), (0, class_validator_1.IsString)()];
            _password_decorators = [(0, swagger_1.ApiProperty)({ description: 'Password' }), (0, class_validator_1.IsString)()];
            __esDecorate(null, null, _phone_decorators, { kind: "field", name: "phone", static: false, private: false, access: { has: function (obj) { return "phone" in obj; }, get: function (obj) { return obj.phone; }, set: function (obj, value) { obj.phone = value; } }, metadata: _metadata }, _phone_initializers, _phone_extraInitializers);
            __esDecorate(null, null, _password_decorators, { kind: "field", name: "password", static: false, private: false, access: { has: function (obj) { return "password" in obj; }, get: function (obj) { return obj.password; }, set: function (obj, value) { obj.password = value; } }, metadata: _metadata }, _password_initializers, _password_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CaptainLoginDto = CaptainLoginDto;
var SubscriptionPaymentDto = function () {
    var _a;
    var _paymentMethod_decorators;
    var _paymentMethod_initializers = [];
    var _paymentMethod_extraInitializers = [];
    var _amount_decorators;
    var _amount_initializers = [];
    var _amount_extraInitializers = [];
    var _receiptImage_decorators;
    var _receiptImage_initializers = [];
    var _receiptImage_extraInitializers = [];
    var _senderName_decorators;
    var _senderName_initializers = [];
    var _senderName_extraInitializers = [];
    var _transactionDate_decorators;
    var _transactionDate_initializers = [];
    var _transactionDate_extraInitializers = [];
    return _a = /** @class */ (function () {
            function SubscriptionPaymentDto() {
                this.paymentMethod = __runInitializers(this, _paymentMethod_initializers, void 0);
                this.amount = (__runInitializers(this, _paymentMethod_extraInitializers), __runInitializers(this, _amount_initializers, void 0));
                this.receiptImage = (__runInitializers(this, _amount_extraInitializers), __runInitializers(this, _receiptImage_initializers, void 0));
                this.senderName = (__runInitializers(this, _receiptImage_extraInitializers), __runInitializers(this, _senderName_initializers, void 0));
                this.transactionDate = (__runInitializers(this, _senderName_extraInitializers), __runInitializers(this, _transactionDate_initializers, void 0));
                __runInitializers(this, _transactionDate_extraInitializers);
            }
            return SubscriptionPaymentDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _paymentMethod_decorators = [(0, swagger_1.ApiProperty)({ description: 'Payment method', enum: ['Jawwal Pay', 'PalPay', 'Bank of Palestine'] }), (0, class_validator_1.IsEnum)(['Jawwal Pay', 'PalPay', 'Bank of Palestine'])];
            _amount_decorators = [(0, swagger_1.ApiProperty)({ description: 'Amount paid' }), (0, class_validator_1.IsNumber)()];
            _receiptImage_decorators = [(0, swagger_1.ApiProperty)({ description: 'Receipt/transfer proof image URL' }), (0, class_validator_1.IsString)()];
            _senderName_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Sender name' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _transactionDate_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Transaction date' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _paymentMethod_decorators, { kind: "field", name: "paymentMethod", static: false, private: false, access: { has: function (obj) { return "paymentMethod" in obj; }, get: function (obj) { return obj.paymentMethod; }, set: function (obj, value) { obj.paymentMethod = value; } }, metadata: _metadata }, _paymentMethod_initializers, _paymentMethod_extraInitializers);
            __esDecorate(null, null, _amount_decorators, { kind: "field", name: "amount", static: false, private: false, access: { has: function (obj) { return "amount" in obj; }, get: function (obj) { return obj.amount; }, set: function (obj, value) { obj.amount = value; } }, metadata: _metadata }, _amount_initializers, _amount_extraInitializers);
            __esDecorate(null, null, _receiptImage_decorators, { kind: "field", name: "receiptImage", static: false, private: false, access: { has: function (obj) { return "receiptImage" in obj; }, get: function (obj) { return obj.receiptImage; }, set: function (obj, value) { obj.receiptImage = value; } }, metadata: _metadata }, _receiptImage_initializers, _receiptImage_extraInitializers);
            __esDecorate(null, null, _senderName_decorators, { kind: "field", name: "senderName", static: false, private: false, access: { has: function (obj) { return "senderName" in obj; }, get: function (obj) { return obj.senderName; }, set: function (obj, value) { obj.senderName = value; } }, metadata: _metadata }, _senderName_initializers, _senderName_extraInitializers);
            __esDecorate(null, null, _transactionDate_decorators, { kind: "field", name: "transactionDate", static: false, private: false, access: { has: function (obj) { return "transactionDate" in obj; }, get: function (obj) { return obj.transactionDate; }, set: function (obj, value) { obj.transactionDate = value; } }, metadata: _metadata }, _transactionDate_initializers, _transactionDate_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.SubscriptionPaymentDto = SubscriptionPaymentDto;
