CREATE TABLE `comment_reactions` (
	`comment_id` text NOT NULL,
	`visitor` text NOT NULL,
	`reaction` text NOT NULL,
	PRIMARY KEY(`comment_id`, `visitor`)
);
--> statement-breakpoint
CREATE TABLE `comment_replies` (
	`id` text PRIMARY KEY NOT NULL,
	`comment_id` text NOT NULL,
	`visitor` text NOT NULL,
	`name` text NOT NULL,
	`text` text NOT NULL,
	`created_at` text NOT NULL,
	`status` text DEFAULT 'published' NOT NULL
);
--> statement-breakpoint
CREATE INDEX `comment_replies_comment_date` ON `comment_replies` (`comment_id`,`created_at`);--> statement-breakpoint
CREATE TABLE `reply_reports` (
	`reply_id` text NOT NULL,
	`visitor` text NOT NULL,
	PRIMARY KEY(`reply_id`, `visitor`)
);
