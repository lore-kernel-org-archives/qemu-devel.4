Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3B0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=Bkm6Lunb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Lz-0000ON-Pr; Tue, 22 Dec 2026 12:08:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xg3Lg-0000Kj-Ow
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:08:29 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xg3Le-0008Pz-1g
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:08:27 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so758532f8f.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1797959304; x=1798564104; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UOk+sQbA3jw2OvukVN6943MDf0cqaG3a725Jdb6pS78=;
 b=Bkm6LunbSLtx4D4s6iIVtuWC9VHRzwVhFM7XwXY6F8ZiEnm5+WONlI2jo/fKngPVzD
 UM5JsZCmpve4rxtmfgLvGp017i1tLuaSeVERLozCyEk0tXFQeK274iN4y+4vYp6vQTVA
 h0/lAds+KOZ/2CvSZmdOgnlc5D0TEkYMQj6+uGD9kFQOMkb2SOR+qb4dXC7KzE92GANT
 MJ/8O89iVA8vmIIsykBaynaBpHTaGPu1lTeNv/ME0rgbH8tGONrP8bhq3faSXQ12ce85
 OaggSPp+aayFITouhaNB5WcoxKXOKAQzqV9ffH4NJi0V4R/f+sRIM0qgOLeTha48nxXB
 9LSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959304; x=1798564104;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UOk+sQbA3jw2OvukVN6943MDf0cqaG3a725Jdb6pS78=;
 b=VKlNqmAOn8Uszc2F9/4x5xjpEhL3u/k704LxVFF4rQ11s7EqioGdvm9mRUJki8w025
 HwsvSYDbwOQ8Um5hfPYamWpG2okdy3kHfueEsK6RYX8dOeMLxM9bs+Jn+L+MRo6QB5mN
 pKDj8Hc9N9jfcUNZz/DzGDc+SEB/0YduBaQzbxHF006tzeHaxEWxMouQfNqGb8160jUG
 7yrzJwfPbNuj9r7QMUVSMF1Yc//aMrmxCOwPIfj8QtfQtv5Walkzburkw7shzCDDa4Z0
 JraVjfdAsFiV1ktST9Ye5/ajQUHadFRCNoUpYI1t8kOoMt85Q2xa3qTq5wSh9lFLkpLw
 ZMcA==
X-Gm-Message-State: AB4q+uHE4UUurzOyi/RrfcQ/O4T7tpoSW+eA1gD5AC+B8LEonXA84q4J
 rDfmsKNqDS7Sa+HnfyBBRgHX1NukFA7mPs7C+24xV8yCvYNbHsiBQaAYsDY30wS8pyGdNawyKP1
 bsUOF
X-Gm-Gg: AZFdTZelo0pVkL124Yw5EYQnmW3iWT4xUtNgVplEkBedesGGzYJIoh2NMSyQ0V3UW9o
 BEEpOKor6/GqRi6+xZZKe57j/V1cNXWdkTJyl1wmqTM/PjhRaBugkEoaoNNsL6yJZaYEBBWqk4O
 6XZ8f/gWZ95rPKpVcSeMHpBuk75lYvW9he+Eipw6sI/VwYRnEVJO9yopW45slwEk2/GqaHn+sdA
 ZxfOOXGXQZ6a5dOSbMuYxhgzpFBFVF0mvTLR3ih1Yo1z2hdKwuv+Vl5GHg42+r1V55ScNCisyXR
 tCmNhcMvWEyn7aXIIYLDjurZJci8Lcrx+EOVFK8iHfw4neeYzHSFswwrfhuAUZZSqouNBjKEkA4
 /uAgGW9WPZXUweWnubtFTUvnA3TyVhNkdbbj/dGgkYpvVsTUfqm8SkSH/3qv8BzGXeIs/6tnC+D
 TZLvSrz09NV4ELlRxz3Rrrh2iD5IcE78jukzwkuSbXYFYA+5erZfmGjL4U522jNSXy9MsCW3UPr
 cagMWD3mmbgS4Sh5sPLO/Whd4awnZoGwBdrbBpKbQuKwMwfWBToPU6yfY9qYkxmvUSDJmZNvJao
 5MFCefRDSrUxwHitpmV7y3aZuPX7ErUFfOf5VvJWX7R1DJuS
X-Received: by 2002:a05:6000:40db:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4f00e1d937dmr5309783f8f.53.1797959304159; 
 Tue, 22 Dec 2026 09:08:24 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:70b2:2911:8ca9:58b0])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm20250362f8f.58.2026.12.22.09.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:08:23 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
Subject: [PATCH 2/2] tests/qtest/migration: test a multifd channel setup
 failure
Date: Tue, 22 Dec 2026 18:08:19 +0100
Message-ID: <20261222170820.986978-3-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222170820.986978-1-den@openvz.org>
References: <20261222170820.986978-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=den@openvz.org; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Denis V. Lunev <den@openvz.org>

Migrate to an fdset with direct-io enabled but without a descriptor opened
with O_DIRECT. The main channel opens and the multifd channels do not. The
migration must fail with the source VM still running, and must succeed
once direct-io is turned off.

Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Fabiano Rosas <farosas@suse.de>
---
 tests/qtest/migration/file-tests.c | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/tests/qtest/migration/file-tests.c b/tests/qtest/migration/file-tests.c
index c7e4b05c61c..1aaa6a96518 100644
--- a/tests/qtest/migration/file-tests.c
+++ b/tests/qtest/migration/file-tests.c
@@ -295,6 +295,42 @@ static void test_multifd_file_mapped_ram_fdset_dio(char *name,
 
     test_file_common(args, true);
 }
+
+static void test_multifd_file_mapped_ram_fdset_no_dio_fd(char *name,
+                                                         MigrateCommon *args)
+{
+    g_autofree char *file = g_strdup_printf("%s/%s", tmpfs, FILE_TEST_FILENAME);
+    g_autofree char *uri = g_strdup_printf("file:/dev/fdset/1,offset=%d",
+                                           FILE_TEST_OFFSET);
+    QTestState *from, *to;
+
+    if (!probe_o_direct_support(tmpfs)) {
+        g_test_skip("Filesystem does not support O_DIRECT");
+        return;
+    }
+
+    args->start.caps[MIGRATION_CAPABILITY_MAPPED_RAM] = true;
+    args->start.caps[MIGRATION_CAPABILITY_MULTIFD] = true;
+
+    if (migrate_start(&from, &to, &args->start)) {
+        return;
+    }
+
+    fdset_add_fds(from, file, O_CREAT | O_WRONLY, 2, false);
+    migrate_ensure_converge(from);
+    wait_for_serial("src_serial");
+
+    /* direct-io needs an O_DIRECT fd, so the multifd channels fail to open */
+    migrate_set_parameter_bool(from, "direct-io", true);
+    migrate_qmp(from, to, uri, NULL, "{}");
+    wait_for_migration_fail(from, false);
+
+    migrate_set_parameter_bool(from, "direct-io", false);
+    migrate_qmp(from, to, uri, NULL, "{}");
+    wait_for_migration_complete(from);
+
+    migrate_end(from, to, false);
+}
 #endif /* !_WIN32 */
 
 static void migration_test_add_file_smoke(MigrationTestEnv *env)
@@ -359,5 +395,7 @@ void migration_test_add_file(MigrationTestEnv *env)
                        test_multifd_file_mapped_ram_fdset);
     migration_test_add("/migration/multifd/file/mapped-ram/fdset/dio",
                        test_multifd_file_mapped_ram_fdset_dio);
+    migration_test_add("/migration/multifd/file/mapped-ram/fdset/no-dio-fd",
+                       test_multifd_file_mapped_ram_fdset_no_dio_fd);
 #endif
 }
-- 
2.55.0


