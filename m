Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E4C606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNoU/PLi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgZF8-0004DP-3r; Wed, 23 Dec 2026 22:11:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZF1-0004BV-Pp
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:43 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZEz-00069Z-Lc
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:43 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so1855897f8f.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081899; x=1798686699; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FRnvQE5AN4hPJTSiuJ7fVO7kYO1Y+WnJ9iUK+Ym6jwc=;
 b=pNoU/PLiCb07JdnSdqjKcx9zN4U6lJoa99AXyLLg3kfLxkWKvCu+Hp893qGil4dDOF
 rx+OGILmIoA8iYGnl6moB/zOagDQAvse/Zcma1XuiLyf50qhU3ysxpi3TV5bKWvLLwXk
 po6BWDWObrr/EDLY/wkrI3ZzDAL1h6hQAWtPD9PDdZ+Dz9uCd9dsiUo4rBLHsrm+6Uur
 u3uiY/+6YqCIs1inbJjbO1MaySoEvktrhiVxXJ8urXSClR/slNRk1ftd6PMwU1L/JMht
 BlUTo7pnbKFkqtQV6wUJGiyJxx3zlUu0krN8lv19uk5ioM+tb+LnXvU1cARgI5Va1Jgh
 USGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081899; x=1798686699;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FRnvQE5AN4hPJTSiuJ7fVO7kYO1Y+WnJ9iUK+Ym6jwc=;
 b=ZEVVmnbPVkTOr4PlXvCjO5w/Ro4sadPfxAlyLKBcbl/Grp73dPwJnI5GvZ2M+Fvo9T
 nC8GtOV4llHVUK+Nl3+4OQ/5uOoaFscOXOvck4xhz1qEhpd7QAd6z67bSQa9ZCPKUBKG
 wO5EWF6QjZ+/1OtZHJF5MGK06wbVQXh6VjuPgCMnQsDLFgUgEI0GHWJyPnhYa3aLIOqb
 brwAsbUPWOOn5wjVju7lTj6J1cOOhptMsr2PON16/+ebO8x1lizDIDgl4ezZ9JZ9KWI0
 r7udXJpAJ6klnFz+hCRBw7HyVJWISCq3MzXfnqp4T9hcWQT687FW6ZxtDaCBt1zX4PEe
 lDog==
X-Gm-Message-State: AB4q+uHETC7G0FHI06yDs8qcIBTc+ozZmdtUquRfrmWb0dlHMthD/gbr
 H2zY5YyQCDjeVYj4bdEvWQf8NIh5nKRIK86fTbVxUkGdhhBHT+eIcs5WBUNZE8BORgWwsA==
X-Gm-Gg: AZFdTZfVkPJ1FuX6NSCTg2cBfJj1fFuOqH2Oo+kYkZTAdshnaLHKU123vmsfRZwaTp2
 G82NCNGq+VcLFYomFAeJ2srutIZSwzswqqu+82cyo7jjLSRo+feIzZQRXtbGM4tHfhndu/T5v9S
 kgwJjzDPbCfrOzBMRWoyZN0k5jrOxbrj1qDYRITL4g0GMu1RCCb2Y+4c2eUl44iUufmcs4Vwj2n
 vMhPikrfYx7t7tM7D7TIONwpuzaEO8H0uPGZV0pTuO68u70t9XI0rSfs/TJicwqoxekgfEzTAdO
 FFqMhpk6MEcf25qW3MEfYnPQCgh2G8XC7Ts3+YTxf4GTe5Vvga07Btij236JBeCng2eaC36qFH5
 DrX9zmTK9CJlrCOdMwFnKFA6Vco0OlvvqbdNpjQmN5UEtBbR6Ovxhg3ieQUgbfYvrAhim8gp11r
 Dw1SCog2bfWgxtK51AMH5oyVfOjyxiy2l69oirtHDrVUN7kuf/A4UOjlPYHCNiay0Pc7NhVjqTY
 /RZSL7Y8gQlHFpaSphRXY4NuAw5F47d9S/h2wlQe0AtFnIzdOBCf6OSkNDbEFzn6es+DIQwiQGZ
 i/ODRqt9zKdynBcWYTbpgX+ZxrTI2QL8vvR2x/7iqPOqjbY29hgh985nPuZiP9OHdsbVw8F0cnj
 9tmBddrj7Kpa8PaGTr4Vf
X-Received: by 2002:a05:6000:2485:b0:4f1:4aaa:a361 with SMTP id
 ffacd0b85a97d-4f14aaaa515mr4875491f8f.7.1798081899097; 
 Wed, 23 Dec 2026 19:11:39 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.11.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:11:37 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com,
 "Edgar E . Iglesias" <edgar.iglesias@amd.com>
Subject: [PATCH v3 02/15] hw/core: Add Remote Port header helpers
Date: Thu, 24 Dec 2026 04:11:07 +0100
Message-ID: <20261224031120.1124583-3-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

Introduce core packet handling logic for Remote Port
protocol. This includes helpers for encoding and decoding
packet headers and payload.

Preserved existing MIT license for hw/core/remote-port-proto.c.

Signed-off-by: Edgar E. Iglesias <edgar.iglesias@amd.com>
Signed-off-by: Takahiro Nakata <takahiro.nakata.wr@renesas.com>
Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/core/remote-port-proto.c         | 81 +++++++++++++++++++++++++++++
 include/hw/core/remote-port-proto.h |  8 +++
 2 files changed, 89 insertions(+)
 create mode 100644 hw/core/remote-port-proto.c

diff --git a/hw/core/remote-port-proto.c b/hw/core/remote-port-proto.c
new file mode 100644
index 0000000000..ae99279355
--- /dev/null
+++ b/hw/core/remote-port-proto.c
@@ -0,0 +1,81 @@
+/*
+ * SPDX-License-Identifier: MIT
+ *
+ * Remote-port protocol
+ *
+ * Copyright (c) 2013 Xilinx Inc
+ * Written by Edgar E. Iglesias <edgar.iglesias@xilinx.com>
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a copy
+ * of this software and associated documentation files (the "Software"), to deal
+ * in the Software without restriction, including without limitation the rights
+ * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
+ * copies of the Software, and to permit persons to whom the Software is
+ * furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
+ * THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+ * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+ * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
+ * THE SOFTWARE.
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/bswap.h"
+#include "hw/core/remote-port-proto.h"
+
+static const char *rp_cmd_names[RP_CMD_max + 1] = {
+    [RP_CMD_nop] = "nop",
+    [RP_CMD_hello] = "hello",
+    [RP_CMD_cfg] = "cfg",
+    [RP_CMD_read] = "read",
+    [RP_CMD_write] = "write",
+    [RP_CMD_interrupt] = "interrupt",
+    [RP_CMD_sync] = "sync",
+};
+
+const char *rp_cmd_to_string(enum rp_cmd cmd)
+{
+    assert(cmd <= RP_CMD_max);
+    return rp_cmd_names[cmd];
+}
+
+int rp_decode_hdr(struct rp_pkt *pkt)
+{
+    int used = 0;
+
+    pkt->hdr.cmd = be32_to_cpu(pkt->hdr.cmd);
+    pkt->hdr.len = be32_to_cpu(pkt->hdr.len);
+    pkt->hdr.id = be32_to_cpu(pkt->hdr.id);
+    pkt->hdr.flags = be32_to_cpu(pkt->hdr.flags);
+    pkt->hdr.dev = be32_to_cpu(pkt->hdr.dev);
+    used += sizeof pkt->hdr;
+    return used;
+}
+
+int rp_decode_payload(struct rp_pkt *pkt)
+{
+    int used = 0;
+
+    switch (pkt->hdr.cmd) {
+    /* TBD */
+    default:
+        break;
+    }
+    return used;
+}
+
+void rp_encode_hdr(struct rp_pkt_hdr *hdr, uint32_t cmd, uint32_t id,
+                   uint32_t dev, uint32_t len, uint32_t flags)
+{
+    hdr->cmd = cpu_to_be32(cmd);
+    hdr->len = cpu_to_be32(len);
+    hdr->id = cpu_to_be32(id);
+    hdr->dev = cpu_to_be32(dev);
+    hdr->flags = cpu_to_be32(flags);
+}
diff --git a/include/hw/core/remote-port-proto.h b/include/hw/core/remote-port-proto.h
index 4ac7cbe850..100c67fec0 100644
--- a/include/hw/core/remote-port-proto.h
+++ b/include/hw/core/remote-port-proto.h
@@ -267,4 +267,12 @@ struct rp_pkt {
     };
 };
 
+const char *rp_cmd_to_string(enum rp_cmd cmd);
+int rp_decode_hdr(struct rp_pkt *pkt);
+int rp_decode_payload(struct rp_pkt *pkt);
+
+void rp_encode_hdr(struct rp_pkt_hdr *hdr,
+                   uint32_t cmd, uint32_t id, uint32_t dev, uint32_t len,
+                   uint32_t flags);
+
 #endif
-- 
2.43.0


