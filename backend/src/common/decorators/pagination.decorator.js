"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.Pagination = void 0;
var common_1 = require("@nestjs/common");
exports.Pagination = (0, common_1.createParamDecorator)(function (data, ctx) {
    var request = ctx.switchToHttp().getRequest();
    var page = parseInt(request.query.page) || 1;
    var limit = parseInt(request.query.limit) || 10;
    var sort = request.query.sort || 'createdAt';
    var order = request.query.order || 'DESC';
    return {
        page: page > 0 ? page : 1,
        limit: limit > 0 && limit <= 100 ? limit : 10,
        sort: sort,
        order: order === 'ASC' ? 'ASC' : 'DESC',
    };
});
