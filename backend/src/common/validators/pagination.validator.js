"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.PaginationParams = void 0;
var common_1 = require("@nestjs/common");
exports.PaginationParams = (0, common_1.createParamDecorator)(function (data, ctx) {
    var request = ctx.switchToHttp().getRequest();
    var page = parseInt(request.query.page) || 1;
    var limit = parseInt(request.query.limit) || 10;
    var sort = request.query.sort || 'createdAt';
    var order = request.query.order || 'DESC';
    return {
        page: Math.max(1, page),
        limit: Math.max(1, Math.min(limit, 100)),
        sort: sort,
        order: order === 'ASC' ? 'ASC' : 'DESC',
    };
});
