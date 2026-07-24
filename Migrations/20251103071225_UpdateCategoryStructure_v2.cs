using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace LibraryManager.Migrations
{
    /// <inheritdoc />
    public partial class UpdateCategoryStructure_v2 : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_Books_CategorySmalls_CategorySmallId",
                table: "Books");

            migrationBuilder.AlterColumn<int>(
                name: "CategorySmallId",
                table: "Books",
                type: "int",
                nullable: true,
                oldClrType: typeof(int),
                oldType: "int");

            migrationBuilder.AddForeignKey(
                name: "FK_Books_CategorySmalls_CategorySmallId",
                table: "Books",
                column: "CategorySmallId",
                principalTable: "CategorySmalls",
                principalColumn: "Id");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_Books_CategorySmalls_CategorySmallId",
                table: "Books");

            migrationBuilder.AlterColumn<int>(
                name: "CategorySmallId",
                table: "Books",
                type: "int",
                nullable: false,
                defaultValue: 0,
                oldClrType: typeof(int),
                oldType: "int",
                oldNullable: true);

            migrationBuilder.AddForeignKey(
                name: "FK_Books_CategorySmalls_CategorySmallId",
                table: "Books",
                column: "CategorySmallId",
                principalTable: "CategorySmalls",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }
    }
}
