Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DE0606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sMWnv7i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjc0k-0006H7-Rn; Fri, 01 Jan 2027 07:45:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <supernitsuasnowpee@gmail.com>)
 id 1xjXMK-00009b-47
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 02:47:32 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <supernitsuasnowpee@gmail.com>)
 id 1xjXMI-00086O-Ba
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 02:47:31 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f5a104417eso66615795ad.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 23:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798789647; x=1799394447; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qTb83dfDsp3ANs+UCG+Z+6oRVP16LdLdS/gfcPhP0JY=;
 b=0sMWnv7iBvYwr51i+3weHXqIrxRQsL01KUri0LfUTGpdleGyXxy75zZcBwBJk/45h6
 PaLaK5ab9tG0qr/7soR3B5CyH4+vJgSc+G1+Eqk5LowQiQCtZIK3UAE1Ha1s/iuzbZtD
 HbG8nEZ1o74YhttpBfkuJeZ6rEnfGupxeRJ+8oDS/Gm/bx9B/JM4YXdExStqikoczTv/
 ZtupEi0ZEm3bpjiEh7B0nThGHEBMAqRfwS4buBpE/gLnhOweVRDu8+VVSRZQLbuShYaY
 MmGpbFwq6Agxw+3CcwnAfNf7spOL6jthghss0HNegmdHtxQPzgcZoYuTjwaUymXqbYah
 /MuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798789647; x=1799394447;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:sender:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qTb83dfDsp3ANs+UCG+Z+6oRVP16LdLdS/gfcPhP0JY=;
 b=ZvSHEpSfqV0h3vEthFUbxOj4kb9mWhBQeD2XtE6XmDVJcHXQHdMk0YOKvmdl8yAc9Y
 VZKGzQou7YANcas18+kJkwAGYVCNoizCb6WvFpAcYcBQ1m633bthYtJaFW6Idx7QXmHi
 SZ4IGJhoIrBvgtOrmwoqmt6ooCZccBv8s3FPOcM33K9FO62+ucOy01api+a7JhjjN+XF
 ne1bbaIuNf8Cpc6lKabSWACZRjwWuAO1dNA+77uRG8oBXPusQmpfTvc63v7zKjrIkGmL
 sXdEh0wb0MVfXkt+Yfe5Jk+in7H/D044F5QW75idxIxokWc0K4JOfmxYHVVpa4k3ceNJ
 yM1Q==
X-Gm-Message-State: AB4q+uGSFW04yUdr8FIM4sqAN/9o+8CTyuBRQBqDb3KJuV+7cUL14cfh
 6KMnOg0NWzsupK790vAnxoFbDQKMfpGWFa5jHE0ie7K2PWxKQLdwD+Nu
X-Gm-Gg: AZFdTZdYHafEAjyOzWx0moYJWWtgbE2EuDQbTnU3HlEO9zc10n+KzHumWW/OLJ+h46I
 WXfquXgTs98DdbnumCGQUWa5uWk8wDaUN4wcTFnWsfFTaZgFqYtpRtD/etkH4wG8nCp15Yv0uuK
 iT5SCf4vYxSOG2nuUl8uA3oHUecqSzS9LjlGn3339YnmevqIh0tDX62+0KnrvSD4PHu3TTA//ox
 6SnJyS9eOito1SBxHjTfWhF2XmTqywCJXBF7XFookjfcDCIxXC03C5iTyFC36xZg6/wYXkaORLh
 t6X4M/CXpyCIUcONfY2Z73BDWzXs1iZdMvmbi318qcXnX1AdtBSOztxuoffGmKyyV+LcEJxOy6W
 yUSuvq2WTMb4N74EqF/kAXqqESJ275/FzE3O1vTTUEe6dOmMBhU8YnC99yv0uUQtLXD6glGnQsk
 RqRdINmLKlB/WPWCY3VWCl0ZFkg7dCkkMTughchYXBT0wuQSRRaTQNvVY6SGP8TdULfFWzw/AR6
 R1ADSZRPsUpjcuOUx8aw/LV4uPsx7f49uLNCU6ltXE3v2MEqtsxVUdnrStw4xQAIRJnQRSQXKSY
 JhqWNj3QDSgAizxi4uqJvbN7V5qefTJln423hOGc3kmLf2bXSgBDlwU8l9EpexplhvTbRwAWghN
 oOj5sEVGpo4/WnFTkjk6jzfR6xLRUvASiV5W42h02hO+mkwPMezrw+ToWroc=
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id
 d9443c01a7336-2f7722820b7mr195184135ad.40.1798789647197; 
 Thu, 31 Dec 2026 23:47:27 -0800 (PST)
Received: from [127.0.1.1] (n58-110-95-24.mas4.nsw.optusnet.com.au.
 [58.110.95.24]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f76c346984sm215621265ad.43.2026.12.31.23.47.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:47:25 -0800 (PST)
From: James Poulos <supernitsuasnowpee@gmail.com>
Date: Fri, 01 Jan 2027 18:47:20 +1100
Subject: [PATCH] firmware: qemu_fw_cfg: use sysfs_emit() in show functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-qemu-fw-cfg-sysfs-emit-v1-1-4b606e2c644a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAdaN2sC/yXMSw6DMAwA0asgr2spDkh8roK6oMGhRoKWGAoIc
 femdPkWMwcoB2GFKjkg8EdUXmME3RJwz2bsGKWNBmtsbsgQTjws6Fd0vkPd1SvyIDM2WWZSopY
 KW0KM34G9bNe4vv+ty6NnN/9ucJ5fkz2o0noAAAA=
X-Change-ID: 20270101-qemu-fw-cfg-sysfs-emit-a440311d1829
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, James Poulos <supernitsuasnowpee@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798789642; l=2289;
 i=supernitsuasnowpee@gmail.com; s=20261229; h=from:subject:message-id;
 bh=yI5/5eYyr9+qHe4K6VOZRBPiDhgdXuyiFeAnoy967K4=;
 b=Td/4EkA1JycEPmNEEhbfnq2GSdGfnJvz0d9YXmRlFJ97PF/6SuLFCOykJxX+xptrTh1zdydN9
 u36y1BYcErFBublXLzJjlF9cjVqpfm2ZLoNgpDlF3c+oCulgsLIKajY
X-Developer-Key: i=supernitsuasnowpee@gmail.com; a=ed25519;
 pk=lF3AYHyqfrLglvR8YiBoxa9KJXPWHD/ZiyvRpjDBYE0=
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=supernitsuasnowpee@gmail.com; helo=mail-pl1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 07:45:28 -0500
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Documentation/filesystems/sysfs.rst recommends sysfs_emit() for formatting
values returned to user space from show() methods. Unlike sprintf(), it
knows that the sysfs buffer is a single page and cannot write past it.

Convert the show functions for the rev, size, key and name attributes.
The values are all short, so this does not fix an overflow, and the
output does not change.

fw_cfg_cmdline_get() is left alone: it is a module parameter callback,
not a sysfs show() method, and already limits its output to PAGE_SIZE.

This patch and its changelog were written with Claude Code
(Claude Opus 5.6), which also tested it: on QEMU x86_64 (pc
and q35), all values read from sysfs were identical before and
after the change.

Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
---
 drivers/firmware/qemu_fw_cfg.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/qemu_fw_cfg.c b/drivers/firmware/qemu_fw_cfg.c
index 891a7b21e4b4..3d789ed1a46a 100644
--- a/drivers/firmware/qemu_fw_cfg.c
+++ b/drivers/firmware/qemu_fw_cfg.c
@@ -301,7 +301,7 @@ static int fw_cfg_do_platform_probe(struct platform_device *pdev)
 static ssize_t fw_cfg_showrev(struct kobject *k, struct kobj_attribute *a,
 			      char *buf)
 {
-	return sprintf(buf, "%u\n", fw_cfg_rev);
+	return sysfs_emit(buf, "%u\n", fw_cfg_rev);
 }
 
 static const struct kobj_attribute fw_cfg_rev_attr = {
@@ -403,17 +403,17 @@ struct fw_cfg_sysfs_attribute fw_cfg_sysfs_attr_##_attr = { \
 
 static ssize_t fw_cfg_sysfs_show_size(struct fw_cfg_sysfs_entry *e, char *buf)
 {
-	return sprintf(buf, "%u\n", e->size);
+	return sysfs_emit(buf, "%u\n", e->size);
 }
 
 static ssize_t fw_cfg_sysfs_show_key(struct fw_cfg_sysfs_entry *e, char *buf)
 {
-	return sprintf(buf, "%u\n", e->select);
+	return sysfs_emit(buf, "%u\n", e->select);
 }
 
 static ssize_t fw_cfg_sysfs_show_name(struct fw_cfg_sysfs_entry *e, char *buf)
 {
-	return sprintf(buf, "%s\n", e->name);
+	return sysfs_emit(buf, "%s\n", e->name);
 }
 
 static FW_CFG_SYSFS_ATTR(size);

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-qemu-fw-cfg-sysfs-emit-a440311d1829

Best regards,
--  
James Poulos <supernitsuasnowpee@gmail.com>


