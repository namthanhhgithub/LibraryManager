using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace LibraryManager.Migrations
{
    /// <inheritdoc />
    public partial class AddUserDeleteCascadeRules : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_AuthorBook_Authors_AuthorsId",
                table: "AuthorBook");

            migrationBuilder.DropForeignKey(
                name: "FK_AuthorBook_Books_BooksId",
                table: "AuthorBook");

            migrationBuilder.DropPrimaryKey(
                name: "PK_AuthorBook",
                table: "AuthorBook");

            migrationBuilder.RenameTable(
                name: "AuthorBook",
                newName: "authorbook");

            migrationBuilder.RenameIndex(
                name: "IX_AuthorBook_BooksId",
                table: "authorbook",
                newName: "IX_authorbook_BooksId");

            migrationBuilder.AlterColumn<string>(
                name: "ApplicationUserId",
                table: "BookLikes",
                type: "varchar(255)",
                maxLength: 255,
                nullable: false,
                oldClrType: typeof(string),
                oldType: "longtext")
                .Annotation("MySql:CharSet", "utf8mb4")
                .OldAnnotation("MySql:CharSet", "utf8mb4");

            migrationBuilder.AddPrimaryKey(
                name: "PK_authorbook",
                table: "authorbook",
                columns: new[] { "AuthorsId", "BooksId" });

            migrationBuilder.CreateIndex(
                name: "IX_Books_DateAdded",
                table: "Books",
                column: "DateAdded");

            migrationBuilder.CreateIndex(
                name: "IX_BookLikes_ApplicationUserId",
                table: "BookLikes",
                column: "ApplicationUserId");

            migrationBuilder.AddForeignKey(
                name: "FK_authorbook_Authors_AuthorsId",
                table: "authorbook",
                column: "AuthorsId",
                principalTable: "Authors",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_authorbook_Books_BooksId",
                table: "authorbook",
                column: "BooksId",
                principalTable: "Books",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_BookLikes_AspNetUsers_ApplicationUserId",
                table: "BookLikes",
                column: "ApplicationUserId",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_authorbook_Authors_AuthorsId",
                table: "authorbook");

            migrationBuilder.DropForeignKey(
                name: "FK_authorbook_Books_BooksId",
                table: "authorbook");

            migrationBuilder.DropForeignKey(
                name: "FK_BookLikes_AspNetUsers_ApplicationUserId",
                table: "BookLikes");

            migrationBuilder.DropIndex(
                name: "IX_Books_DateAdded",
                table: "Books");

            migrationBuilder.DropIndex(
                name: "IX_BookLikes_ApplicationUserId",
                table: "BookLikes");

            migrationBuilder.DropPrimaryKey(
                name: "PK_authorbook",
                table: "authorbook");

            migrationBuilder.RenameTable(
                name: "authorbook",
                newName: "AuthorBook");

            migrationBuilder.RenameIndex(
                name: "IX_authorbook_BooksId",
                table: "AuthorBook",
                newName: "IX_AuthorBook_BooksId");

            migrationBuilder.AlterColumn<string>(
                name: "ApplicationUserId",
                table: "BookLikes",
                type: "longtext",
                nullable: false,
                oldClrType: typeof(string),
                oldType: "varchar(255)",
                oldMaxLength: 255)
                .Annotation("MySql:CharSet", "utf8mb4")
                .OldAnnotation("MySql:CharSet", "utf8mb4");

            migrationBuilder.AddPrimaryKey(
                name: "PK_AuthorBook",
                table: "AuthorBook",
                columns: new[] { "AuthorsId", "BooksId" });

            migrationBuilder.AddForeignKey(
                name: "FK_AuthorBook_Authors_AuthorsId",
                table: "AuthorBook",
                column: "AuthorsId",
                principalTable: "Authors",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_AuthorBook_Books_BooksId",
                table: "AuthorBook",
                column: "BooksId",
                principalTable: "Books",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }
    }
}
