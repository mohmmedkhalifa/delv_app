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
exports.SendMessageDto = exports.MarkAsReadDto = exports.CreateChatMessageDto = void 0;
var class_validator_1 = require("class-validator");
var swagger_1 = require("@nestjs/swagger");
var CreateChatMessageDto = function () {
    var _a;
    var _orderId_decorators;
    var _orderId_initializers = [];
    var _orderId_extraInitializers = [];
    var _receiverId_decorators;
    var _receiverId_initializers = [];
    var _receiverId_extraInitializers = [];
    var _receiverType_decorators;
    var _receiverType_initializers = [];
    var _receiverType_extraInitializers = [];
    var _message_decorators;
    var _message_initializers = [];
    var _message_extraInitializers = [];
    var _image_decorators;
    var _image_initializers = [];
    var _image_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CreateChatMessageDto() {
                this.orderId = __runInitializers(this, _orderId_initializers, void 0);
                this.receiverId = (__runInitializers(this, _orderId_extraInitializers), __runInitializers(this, _receiverId_initializers, void 0));
                this.receiverType = (__runInitializers(this, _receiverId_extraInitializers), __runInitializers(this, _receiverType_initializers, void 0));
                this.message = (__runInitializers(this, _receiverType_extraInitializers), __runInitializers(this, _message_initializers, void 0));
                this.image = (__runInitializers(this, _message_extraInitializers), __runInitializers(this, _image_initializers, void 0));
                __runInitializers(this, _image_extraInitializers);
            }
            return CreateChatMessageDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _orderId_decorators = [(0, swagger_1.ApiProperty)({ description: 'Order ID' }), (0, class_validator_1.IsUUID)()];
            _receiverId_decorators = [(0, swagger_1.ApiProperty)({ description: 'Receiver ID' }), (0, class_validator_1.IsUUID)()];
            _receiverType_decorators = [(0, swagger_1.ApiProperty)({ description: 'Receiver type (user or captain)' }), (0, class_validator_1.IsEnum)(['user', 'captain'])];
            _message_decorators = [(0, swagger_1.ApiProperty)({ description: 'Message content' }), (0, class_validator_1.IsString)()];
            _image_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Image attachment URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _orderId_decorators, { kind: "field", name: "orderId", static: false, private: false, access: { has: function (obj) { return "orderId" in obj; }, get: function (obj) { return obj.orderId; }, set: function (obj, value) { obj.orderId = value; } }, metadata: _metadata }, _orderId_initializers, _orderId_extraInitializers);
            __esDecorate(null, null, _receiverId_decorators, { kind: "field", name: "receiverId", static: false, private: false, access: { has: function (obj) { return "receiverId" in obj; }, get: function (obj) { return obj.receiverId; }, set: function (obj, value) { obj.receiverId = value; } }, metadata: _metadata }, _receiverId_initializers, _receiverId_extraInitializers);
            __esDecorate(null, null, _receiverType_decorators, { kind: "field", name: "receiverType", static: false, private: false, access: { has: function (obj) { return "receiverType" in obj; }, get: function (obj) { return obj.receiverType; }, set: function (obj, value) { obj.receiverType = value; } }, metadata: _metadata }, _receiverType_initializers, _receiverType_extraInitializers);
            __esDecorate(null, null, _message_decorators, { kind: "field", name: "message", static: false, private: false, access: { has: function (obj) { return "message" in obj; }, get: function (obj) { return obj.message; }, set: function (obj, value) { obj.message = value; } }, metadata: _metadata }, _message_initializers, _message_extraInitializers);
            __esDecorate(null, null, _image_decorators, { kind: "field", name: "image", static: false, private: false, access: { has: function (obj) { return "image" in obj; }, get: function (obj) { return obj.image; }, set: function (obj, value) { obj.image = value; } }, metadata: _metadata }, _image_initializers, _image_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CreateChatMessageDto = CreateChatMessageDto;
var MarkAsReadDto = function () {
    var _a;
    var _messageIds_decorators;
    var _messageIds_initializers = [];
    var _messageIds_extraInitializers = [];
    return _a = /** @class */ (function () {
            function MarkAsReadDto() {
                this.messageIds = __runInitializers(this, _messageIds_initializers, void 0);
                __runInitializers(this, _messageIds_extraInitializers);
            }
            return MarkAsReadDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _messageIds_decorators = [(0, swagger_1.ApiProperty)({ description: 'Message IDs to mark as read', type: [String] }), (0, class_validator_1.IsUUID)('4', { each: true })];
            __esDecorate(null, null, _messageIds_decorators, { kind: "field", name: "messageIds", static: false, private: false, access: { has: function (obj) { return "messageIds" in obj; }, get: function (obj) { return obj.messageIds; }, set: function (obj, value) { obj.messageIds = value; } }, metadata: _metadata }, _messageIds_initializers, _messageIds_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.MarkAsReadDto = MarkAsReadDto;
var SendMessageDto = function () {
    var _a;
    var _receiverId_decorators;
    var _receiverId_initializers = [];
    var _receiverId_extraInitializers = [];
    var _receiverType_decorators;
    var _receiverType_initializers = [];
    var _receiverType_extraInitializers = [];
    var _orderId_decorators;
    var _orderId_initializers = [];
    var _orderId_extraInitializers = [];
    var _message_decorators;
    var _message_initializers = [];
    var _message_extraInitializers = [];
    var _image_decorators;
    var _image_initializers = [];
    var _image_extraInitializers = [];
    return _a = /** @class */ (function () {
            function SendMessageDto() {
                this.receiverId = __runInitializers(this, _receiverId_initializers, void 0);
                this.receiverType = (__runInitializers(this, _receiverId_extraInitializers), __runInitializers(this, _receiverType_initializers, void 0));
                this.orderId = (__runInitializers(this, _receiverType_extraInitializers), __runInitializers(this, _orderId_initializers, void 0));
                this.message = (__runInitializers(this, _orderId_extraInitializers), __runInitializers(this, _message_initializers, void 0));
                this.image = (__runInitializers(this, _message_extraInitializers), __runInitializers(this, _image_initializers, void 0));
                __runInitializers(this, _image_extraInitializers);
            }
            return SendMessageDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _receiverId_decorators = [(0, swagger_1.ApiProperty)({ description: 'Receiver ID' }), (0, class_validator_1.IsUUID)()];
            _receiverType_decorators = [(0, swagger_1.ApiProperty)({ description: 'Receiver type' }), (0, class_validator_1.IsEnum)(['user', 'captain'])];
            _orderId_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Order ID' }), (0, class_validator_1.IsUUID)(), (0, class_validator_1.IsOptional)()];
            _message_decorators = [(0, swagger_1.ApiProperty)({ description: 'Message content' }), (0, class_validator_1.IsString)()];
            _image_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Image attachment URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _receiverId_decorators, { kind: "field", name: "receiverId", static: false, private: false, access: { has: function (obj) { return "receiverId" in obj; }, get: function (obj) { return obj.receiverId; }, set: function (obj, value) { obj.receiverId = value; } }, metadata: _metadata }, _receiverId_initializers, _receiverId_extraInitializers);
            __esDecorate(null, null, _receiverType_decorators, { kind: "field", name: "receiverType", static: false, private: false, access: { has: function (obj) { return "receiverType" in obj; }, get: function (obj) { return obj.receiverType; }, set: function (obj, value) { obj.receiverType = value; } }, metadata: _metadata }, _receiverType_initializers, _receiverType_extraInitializers);
            __esDecorate(null, null, _orderId_decorators, { kind: "field", name: "orderId", static: false, private: false, access: { has: function (obj) { return "orderId" in obj; }, get: function (obj) { return obj.orderId; }, set: function (obj, value) { obj.orderId = value; } }, metadata: _metadata }, _orderId_initializers, _orderId_extraInitializers);
            __esDecorate(null, null, _message_decorators, { kind: "field", name: "message", static: false, private: false, access: { has: function (obj) { return "message" in obj; }, get: function (obj) { return obj.message; }, set: function (obj, value) { obj.message = value; } }, metadata: _metadata }, _message_initializers, _message_extraInitializers);
            __esDecorate(null, null, _image_decorators, { kind: "field", name: "image", static: false, private: false, access: { has: function (obj) { return "image" in obj; }, get: function (obj) { return obj.image; }, set: function (obj, value) { obj.image = value; } }, metadata: _metadata }, _image_initializers, _image_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.SendMessageDto = SendMessageDto;
