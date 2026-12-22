Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B648B606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BekBUQtT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfuNJ-0005Zi-Az; Tue, 22 Dec 2026 02:33:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfuNI-0005ZY-0k
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:33:32 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfuNE-00045L-SM
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:33:30 -0500
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6d353b3a710so245399a12.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 23:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797924807; x=1798529607; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n1KEYcIWbFZJ7aYMOT3xulMqSrHBEhPp2qS3CKxZG/Q=;
 b=BekBUQtTNNISh4JTVMAk04zC2AyFsUSTXCDRf9gwa+Ot/zoluo8jnh5vrW+6EdG11E
 ZtE0GSRtDrsvJajHPoPjxCuls5YR/noh7z0qOW1yoY4UTG/Ov9Y+HJ3P1xid8OyAyJl6
 SkYrW6r1+Jhx5fwh371JpvsUrPqDq/3PULM6eBRyiswhIAQUf4qzi5LLKzQR9fu2DBYw
 6mQLkEZEmVlaZI8RdcZB2n9pzxUIiCHgBIONwbE0tR1aoLW+YtBDKPKx218CTeU308yh
 acwXK0SQxWsyrZc298GUYxgSE7CDU13jf/P48nHdsUjLfWUs34NJXAROZHwEI86YjtR9
 PcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924807; x=1798529607;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n1KEYcIWbFZJ7aYMOT3xulMqSrHBEhPp2qS3CKxZG/Q=;
 b=fbrXdodWJ/aGWLJKPL3Oq+PdZgbXSEsSiXkJ/zHniN9DvoglQ/wEmuM/D0GO3dUs/C
 G3XhykoDIyO6Njf5RmU/DuFMO2ggwg/svXnv4FkVMNdjadlCK7hwfpG/bqdpIXsc4cVN
 nFn44u+L3feIcGu6mlVb7DtbliNLCisjH7KrOWOr0CdezMiSxSi1lqB3IRySaeHD9qWo
 UGQIoX5pVUgGTbQCUoHgw5lv3A+31yNrZOrYTpuWAbDEueLdoh32hzTGrHLa54/HWUqi
 phCVq7C2gloMblDjIEGYi78uchFSm4AwJg8s5LfmR5dpCJagKInKof6K3+ggzYQjTwTS
 qLlQ==
X-Gm-Message-State: AB4q+uGLVWqMv9Bz7rRqZh6HSYq8i+qgBPbvrisL4U7/HuPGIVxMqyK1
 +MWHq4sUJfMmFYb1CZJrxMnbdnuC3sahoO8JH9S70G4vRRdI6Ow5xaYA6FaZPB4xSPE6C/gcNLR
 Dad+t1Go=
X-Gm-Gg: AZFdTZcvYHTypLTe75MbN5JsOge6gwqTjXBDtkerjMM1byirddYOWaKUD6UdmGsB9Nn
 DhuLH/M1DdAbywCH0zxGzF2dkZiCoI7JyecRRga/SRQB640ckEFd7GBDVoGblEPZriEB62orJ6h
 yDZZrXAZPXnJqIE7629r3P07uYyyOvoE10zShKvOdnK/b0ZqlCDiJ3g70muQjrfDfygT5xSntL6
 D/x2cyJM1oBbiga20wrJizN/WURqy9EkHdf+gc9dvmfTMddb3SxtUb3OFR8piBYdCVh+agH5JVX
 inb0pw32WK6LnVDgrw/bdzokD3uLl4r7AKDiAnFgs9592BuISsYa/EIMJSpPY12V4m11HNuFX94
 KEXnlnsn4safrVFTXsJKLOcnrVHjleeyfV4ynbhvH10Tf44cgOnV86tRvfDoYBqsVdqfRCJZXWw
 CGKDamPWGfPMg8ffx44bL7PV52KyhN1fEjMDdplYz0HPWsllXPL4Smic46jo6wt/UI0PchAzePL
 o22zFeUSaVWE62S25/WchdCaQ6KNyhPoK4HvoCt1S4Vb797GM9XL8uz5LSUrR+y8U2PEActcQJb
 C9cN/whmRav+erGNNZo396BjSa9qyij+mDbYXhfokELFBN75FRCzUzTbMkQZIPl0PTdTugr1y6p
 /ZnCyaAjxqHSrKaLDPcbuXLIAK4DbFZLKjtuTz7cxVt2gdEl5lFqk288DWA6KZBdAq34lfCep1g
 g+Rtnl4s5uts5Pr3N7KhuD+kWyVtBmTMtovUr5FUyl3ibwMw==
X-Received: by 2002:a05:6402:5110:b0:6bb:d63d:e29e with SMTP id
 4fb4d7f45d1cf-6d2fcc61470mr630278a12.5.1797924806967; 
 Mon, 21 Dec 2026 23:33:26 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf86e05b8fsm1928336a12.0.2026.12.21.23.33.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 21 Dec 2026 23:33:25 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Roman Bolshakov <rbolshakov@ddn.com>, Wei Liu <wei.liu@kernel.org>,
 Phil Dennis-Jordan <phil@philjordan.eu>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] target/i386: emulate: fix translate_res_to_error_code
Date: Tue, 22 Dec 2026 08:33:21 +0100
Message-ID: <20261222073321.82815-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x531.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MMUTranslateResult is an enum of consecutive values, not a set
of bitmasks.
---
 target/i386/emulate/x86_mmu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/i386/emulate/x86_mmu.c b/target/i386/emulate/x86_mmu.c
index 8d4371467f..3720fd61d3 100644
--- a/target/i386/emulate/x86_mmu.c
+++ b/target/i386/emulate/x86_mmu.c
@@ -244,13 +244,13 @@ static int translate_res_to_error_code(MMUTranslateResult res, bool is_write, bo
     if (is_user) {
         error_code |= PG_ERROR_U_MASK;
     }
-    if (!(res & MMU_TRANSLATE_PAGE_NOT_MAPPED)) {
+    if (res == MMU_TRANSLATE_PAGE_NOT_MAPPED) {
         error_code |= PG_ERROR_P_MASK;
     }
     if (is_write) {
         error_code |= PG_ERROR_W_MASK;
     }
-    if (res & MMU_TRANSLATE_INVALID_PT_FLAGS) {
+    if (res == MMU_TRANSLATE_INVALID_PT_FLAGS) {
         error_code |= PG_ERROR_RSVD_MASK;
     }
     return error_code;
-- 
2.54.0 (Apple Git-157)


