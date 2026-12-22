Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF9B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7JdCuUs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfuYk-0000Aq-DL; Tue, 22 Dec 2026 02:45:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfuYW-0008Si-D9
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:45:13 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfuYT-0003GZ-Sl
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:45:07 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6d27e65e629so836600a12.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 23:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797925502; x=1798530302; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XUebvfLw7xqimWSePbwIKBnwbxsT464qKg9O4gOd0+A=;
 b=Y7JdCuUsXAtgBOADLU3bdbKc1LGJrF6tuvHFwrP2EasZgaugyt6QRAVGpei5llgFwZ
 Tu6PFymJZR6ERUiCRfmBUZC4yjfhPyE1u0FLwfP77+R5LsKq3ht1gwDqVyJRnDhUBqxp
 domhWFOCJpbMGdG6xW7dPgyEriPRNDe9q50WNuBC7t19ibt982JQ/eKT9aadjQ1YfyMz
 qd/GhbFn2tRmkjlqBZRNzpBapOre3sN4TIhAbbHcRccFuLLWQCm0UKreZs+8Pnkjmo7D
 bNVaca+mo8DCKUW2fuS5GXypDQO8tiaY1sgjOKjnYakXDsS445lINi/7+CUeXaLewmXd
 HoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797925502; x=1798530302;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XUebvfLw7xqimWSePbwIKBnwbxsT464qKg9O4gOd0+A=;
 b=GNjQd9yEULkfUv2kjDXSapiIzHy2vwuqwv+RAFqkdj6GoOGq24fCVNaQ7o6M2EpbSP
 yOXZKLUz9MtyO5QQwJXDJaSIiak6tfkjDpb80Je5cTN/ogzvybgubRQvwk5ip8drNePW
 0FavKmOoJ14AB2nwmLixgBToPEem5KEzMt4Urvn7baRqYdOcPWEK6GEgSYkHTg1tkhph
 gJTBxWfOzkV2K+UkYo83ykqwpGo7sB0iIt7OUiQE4TX9KaETUp32JFDNROuzRrC4hSwO
 5WhF+BNatXiULYKgXmiafC9MCh/dgaU/yTX6FDBpxzNRsQKKL6hXTZQmJp8O/Y8Iheda
 yGoQ==
X-Gm-Message-State: AB4q+uGoDmaEJIWTG/U9aXARq/6HH+dDP/tnAVojb16OVx/sVln+zYbC
 zSMoCdXINxduLbq77ISJ2X+vmCCnqJznBrgSx6tQGTvVUPTEq4mh6g1E363gjvO41dk98inCFXR
 ImSi3dRs=
X-Gm-Gg: AZFdTZeMS8h6QuCpP7T4ZePOOWa5vYzomxV0fvRQTTSQft8orzXeU+v74h1bXeNvl2v
 LUnN4YokpZkULHJ2LCjoBHV32TYmUlffYYU+U6SWsnWYELXX6xxiIBkK1wls2EIVsLMcwd7iV6H
 x1fZW3u1ib8R0OrM4r5+8guWU882bErVAkzRh4+HphD2hBmf4CMS2/BjcAkw9R4okjX5cm7lk8T
 4E3QDJY7aEBHrPsnSV1GTalJqpal9l2VeVEY/GLmF4d7Uj00buuqa2zu31diShq6BdyR7U+lbh7
 Vk0+bfJyZy5DN68k9Ld0vt/EKtz8zhl4FE1aMvw50JU8I/e1EmDH0zQKqYnRTxujOsIHn+31qEp
 9GcVV6jAnrwczw2JjGJqsQfucrVjW41psDbT7cYIbh9v3uTmggeXuFIE3ARJapNc8mowKG75YWZ
 +yqxTdQZQDfbvcTm3olKD5kgo3pCBwyfaU+0w4QYJHb3VktjDeKXR7zqiZ4uZxzrbG6jTkFCa47
 bqAPPWlVLlEdY1csnaRvuIndgi28VuzPicqIo6geUaiOeClBBFxELGvY6GWp2YZU90hAh1EBuRg
 NkQQpY9LEK9PzhtVz216+3LVGS8nrCHXWoQw9TiPRugfskj2QvxKixfOBK9sBoTVEAkUcgCtgXo
 VXwY6aYrTvhf+JFr9muYt7heZPum3tFmX0yXBJG6mOcCxhkLpT+n+wz/M177S7sS5SY7MFb7vlx
 +mmCv1iZw4ICpZgiLdX9vUtuRBdte6e/94Gn+6x0sP+KSMDwopjC4=
X-Received: by 2002:a17:907:9488:b0:c54:cfb7:892d with SMTP id
 a640c23a62f3a-c59ea82c13fmr73259766b.32.1797925502242; 
 Mon, 21 Dec 2026 23:45:02 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb4bcsm224748166b.25.2026.12.21.23.45.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 21 Dec 2026 23:45:01 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Phil Dennis-Jordan <phil@philjordan.eu>,
 Roman Bolshakov <rbolshakov@ddn.com>, Wei Liu <wei.liu@kernel.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2] target/i386: emulate: fix translate_res_to_error_code
Date: Tue, 22 Dec 2026 08:45:00 +0100
Message-ID: <20261222074500.84259-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x534.google.com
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
index 8d4371467f..26de056aee 100644
--- a/target/i386/emulate/x86_mmu.c
+++ b/target/i386/emulate/x86_mmu.c
@@ -244,13 +244,13 @@ static int translate_res_to_error_code(MMUTranslateResult res, bool is_write, bo
     if (is_user) {
         error_code |= PG_ERROR_U_MASK;
     }
-    if (!(res & MMU_TRANSLATE_PAGE_NOT_MAPPED)) {
+    if (res != MMU_TRANSLATE_PAGE_NOT_MAPPED) {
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


