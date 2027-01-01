Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3C6606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkmYZ30N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjc0j-0006Bo-8m; Fri, 01 Jan 2027 07:45:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <viennaoffh@gmail.com>)
 id 1xjWRp-0005Co-Ty
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 01:49:11 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <viennaoffh@gmail.com>)
 id 1xjWRo-0001Rv-6s
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 01:49:09 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3bb73499772so5574379a91.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 22:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798786142; x=1799390942; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4RrrajiYoAgvSP4j0PDiNQwVvgsZScOeMATCLH2fEZ0=;
 b=MkmYZ30NdZYuDa3ys2E3cf9Dbqs4oJaaqkRNThMoAGAZyUfQxe7Uim5WZn1F5HopQg
 sI98l/6+aOnrbKkxX0hL5fHYauqQgtKAU5+uBXQwdyPiDOmw27no8tPDha85v5uPa/ds
 Vi7R17NfzqjQxTbxqff8JLEzprzu7fiPfRkq5vOWCP6nvLWWnhHiJn/vPYMgpeCyZK82
 k60GaFXWnAX29C6vUSGi94tmhK8H72dts+g0HWb4Gh1lT3rhwPnj9YlAKkqc6mmxIiKh
 le9crmJw6cwGf2UEEhQ8xF4oTgtOJLMtM2UBOZIWgm0k52gtuR0SMb+fcYweJFWEv0Lw
 95JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798786142; x=1799390942;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4RrrajiYoAgvSP4j0PDiNQwVvgsZScOeMATCLH2fEZ0=;
 b=DdJ1I2terP0VCEU9DUbZxnW/iOgI9mXrP+MnLgx/OpYwKJ9BMXk83xEuF99P4Xit9E
 8K6fPTnigGIKeLxjY0lLz1Yw6g/k9K3bSXyfQWjple9Ir6EiZmib12RWrq/3+d44nEAP
 MvMRwngakUBXWbpeiw3zn3MsfyuZUth+tLrkFLZYpj1HsecQSDQnVcaE0xAMTT7EInlo
 plU74wOxNfVUPegrgt45G0nZn6tHXLd/pJqTbjEKds475EItBCBzevNLGnNDV9bxytLL
 Fnzf2ZhH2IzL4vLWtWGQcmuW3V5xVrL1fJEfXGGwv5jkuK38jfyKCvVxG5Lk85q/in1L
 lDgQ==
X-Gm-Message-State: AB4q+uHQO9PEvzXbVXtP8a8YLVOWpBu5DnSXv1LeNCw4pp62Y2Nynz7X
 xqL/I9dpwCfVCxm6wBnmjjlB057kczpDDtNYlsys1pq9l3uFdwFJRG1VewBtYKn/NGk=
X-Gm-Gg: AZFdTZf6QwiOBEWGaSTQuIBqqRfXAdXAnqXGjKzG/lqyHkfAq/a+n4MCJmt1b4+A/bR
 h634vAinWIWeQEVvzdYc4HbFtcGokpNRcPe8Dw4xWTWUImmmUQ3OjJoT6+GbCcgSSVGAJnsRPNs
 N+SwtGRvfIH362TGNkYKf8mpoGdSKUAKwFTdE/jm27y1qn8KyNxXIGhi0bEEDBNUJsrI4wjVMXo
 pUOIBlOgXm06JTS1R7VBhpcClfRwDLooESqGkMQ29KgB1tzN8iVPoMZ8yB7tZPs4vaiylJ2QQXG
 rYm4OlFFQCWIP1RYMpp5rip+xub+3ywNAXueK9LL3kefvvChZA4qP5hE0EEM4Tp/uBkvf1a2/2U
 vwSJrQKHbU9fPGgseNCX+I/t6LwyzPbNIxcjq9MK+XGy3RAtyON58nygy/s6dgi0czBuGZ8Bvdh
 BV/YFhmnfVtb1fKNFznFrHhXL6E4MrC0gv0ovTUe2CEGzoKzztRet5AR4MRdUBugWCfRvHH7SmD
 7qrNmXZhfOqTB1M41s5S3lT5ZLKaljrFE8sLFOkGD3XTRHTKlWsQbN1kRSxJd75nImt4H2f1b3U
 AQQUdh0TV1b/0BMjZRApUOr9ExD77LmSaCdc3Ko4NX5BDDYPFYKAskPQtAY+Rgi2iA8K
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id
 98e67ed59e1d1-3bbbbad09b3mr25957993a91.62.1798786141828; 
 Thu, 31 Dec 2026 22:49:01 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.70])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcb508ed91sm10507012a91.3.2026.12.31.22.49.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 22:49:01 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>
Subject: [PATCH] hw/audio/sb16: validate restored mixer register index
Date: Fri, 01 Jan 2027 14:46:55 +0800
Message-ID: <179878601559.17948.6455565648902895557@viennaoffh.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=viennaoffh@gmail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 07:45:29 -0500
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SB16 VMState restores mixer_nreg as a raw INT32. Its normal guest
interface is a one-byte mixer index register, so valid values are 0..255,
matching mixer_regs[256].

A malformed incoming migration stream can restore a negative or larger
value. mixer_read() and mixer_write_datab() then index mixer_regs without
checking the restored value, resulting in an out-of-bounds access.

Validate the restored value in sb16_post_load() and reject the state before
the device resumes. The change does not alter the VMState layout or version.

Testing:
- x86_64 ASan/UBSan build
- tests/qtest/fuzz-sb16-test: 3/3 passed
- focused qtest migration check: mixer_nreg=256 is rejected by
  sb16_post_load(), while a valid migration completes and inb 0x225
  returns 0xff

Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
 hw/audio/sb16.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/audio/sb16.c b/hw/audio/sb16.c
index 1838d3ef7b..f7b3d79b4c 100644
--- a/hw/audio/sb16.c
+++ b/hw/audio/sb16.c
@@ -1293,6 +1293,10 @@ static int sb16_post_load (void *opaque, int version_id)
     if (s->out_data_len < 0 || s->out_data_len > (int)sizeof(s->out_data)) {
         return -1;
     }
+    if (s->mixer_nreg < 0 ||
+        s->mixer_nreg >= (int)ARRAY_SIZE(s->mixer_regs)) {
+        return -1;
+    }
     if (s->voice) {
         audio_be_close_out(s->audio_be, s->voice);
         s->voice = NULL;

