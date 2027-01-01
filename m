Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6892606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BVcrNUjz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfFj-0000lD-MR; Fri, 01 Jan 2027 11:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFb-0000js-N5
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFZ-0005hd-Lk
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798819984;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SC4iN71qBo90V9Mre+22aXJW2Xvd+lzY6JgRIS4pBHw=;
 b=BVcrNUjzqViphaakb1IabskGVzq1V4hQuTZOvBSvoz4YxBhy30gX8PQJNh2uOs+6qyWjIs
 fVK/iQoji+Tu8+uJ9i5XSz6YPFkhwtBww7L3k7CIpXDG7gzp/EbTnhbNmDOQVUBnxPSa/l
 Xj1Eq80xdf65LT/dLOO2MivZ0b7PWHs=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-396-XDYded0YNb2yFhIap23O6A-1; Fri,
 1 Jan 2027 16:13:01 +0000
X-MC-Unique: XDYded0YNb2yFhIap23O6A-1
X-Mimecast-MFC-AGG-ID: XDYded0YNb2yFhIap23O6A_1798819980
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 180AE195609E; Fri,  1 Jan 2027 16:13:00 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 23C88300517F; Fri,  1 Jan 2027 16:12:58 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH 1/5] tests/tcg: add a test for XXEVAL
Date: Fri,  1 Jan 2027 17:12:50 +0100
Message-ID: <20270101161254.2300884-2-pbonzini@redhat.com>
In-Reply-To: <20270101161254.2300884-1-pbonzini@redhat.com>
References: <20270101161254.2300884-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AI-used-for: tests
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 tests/tcg/ppc64/xxeval.c    | 139 ++++++++++++++++++++++++++++++++++++
 tests/tcg/ppc64/meson.build |   1 +
 2 files changed, 140 insertions(+)
 create mode 100644 tests/tcg/ppc64/xxeval.c

diff --git a/tests/tcg/ppc64/xxeval.c b/tests/tcg/ppc64/xxeval.c
new file mode 100644
index 00000000000..43ce20403b3
--- /dev/null
+++ b/tests/tcg/ppc64/xxeval.c
@@ -0,0 +1,139 @@
+#include <assert.h>
+#include <stdint.h>
+
+typedef uint8_t v16u8 __attribute__((vector_size(16)));
+
+#define CASE_N(M, base, n) M((base) + (n))
+#define CASES_16(M, base)                                             \
+    CASE_N(M, base, 0)  CASE_N(M, base, 1)  CASE_N(M, base, 2)        \
+    CASE_N(M, base, 3)  CASE_N(M, base, 4)  CASE_N(M, base, 5)        \
+    CASE_N(M, base, 6)  CASE_N(M, base, 7)  CASE_N(M, base, 8)        \
+    CASE_N(M, base, 9)  CASE_N(M, base, 10) CASE_N(M, base, 11)       \
+    CASE_N(M, base, 12) CASE_N(M, base, 13) CASE_N(M, base, 14)       \
+    CASE_N(M, base, 15)
+#define CASES_256(M)                                                  \
+    CASES_16(M, 0)   CASES_16(M, 16)  CASES_16(M, 32)  CASES_16(M, 48) \
+    CASES_16(M, 64)  CASES_16(M, 80)  CASES_16(M, 96)  CASES_16(M, 112) \
+    CASES_16(M, 128) CASES_16(M, 144) CASES_16(M, 160) CASES_16(M, 176) \
+    CASES_16(M, 192) CASES_16(M, 208) CASES_16(M, 224) CASES_16(M, 240)
+
+static v16u8 xxe_distinct(v16u8 a, v16u8 b, v16u8 c, unsigned imm)
+{
+    v16u8 d = a;
+
+    switch (imm) {
+#define M(IMM)                                                        \
+    case IMM:                                                         \
+        asm("xxeval %x0, %x1, %x2, %x3, %4"                           \
+            : "=wa"(d) : "wa"(a), "wa"(b), "wa"(c), "i"(IMM));       \
+        break;
+    CASES_256(M)
+#undef M
+    default:
+        break;
+    }
+    return d;
+}
+
+static v16u8 xxe_alias_a(v16u8 a, v16u8 b, v16u8 c, unsigned imm)
+{
+    v16u8 d = a;
+
+    switch (imm) {
+#define M(IMM)                                                        \
+    case IMM:                                                         \
+        asm("xxeval %x0, %x0, %x1, %x2, %3"                           \
+            : "+wa"(d) : "wa"(b), "wa"(c), "i"(IMM));                \
+        break;
+    CASES_256(M)
+#undef M
+    default:
+        break;
+    }
+    return d;
+}
+
+static v16u8 xxe_alias_b(v16u8 a, v16u8 b, v16u8 c, unsigned imm)
+{
+    v16u8 d = b;
+
+    switch (imm) {
+#define M(IMM)                                                        \
+    case IMM:                                                         \
+        asm("xxeval %x0, %x1, %x0, %x2, %3"                           \
+            : "+wa"(d) : "wa"(a), "wa"(c), "i"(IMM));                \
+        break;
+    CASES_256(M)
+#undef M
+    default:
+        break;
+    }
+    return d;
+}
+
+static v16u8 xxe_alias_c(v16u8 a, v16u8 b, v16u8 c, unsigned imm)
+{
+    v16u8 d = c;
+
+    switch (imm) {
+#define M(IMM)                                                        \
+    case IMM:                                                         \
+        asm("xxeval %x0, %x1, %x2, %x0, %3"                           \
+            : "+wa"(d) : "wa"(a), "wa"(b), "i"(IMM));                \
+        break;
+    CASES_256(M)
+#undef M
+    default:
+        break;
+    }
+    return d;
+}
+
+static v16u8 xxe_model(v16u8 a, v16u8 b, v16u8 c, unsigned imm)
+{
+    v16u8 r;
+
+    for (int i = 0; i < 16; i++) {
+        uint8_t v = 0;
+
+        for (int bit = 0; bit < 8; bit++) {
+            unsigned idx = ((a[i] >> bit & 1) << 2) |
+                           ((b[i] >> bit & 1) << 1) |
+                           (c[i] >> bit & 1);
+
+            /* PowerISA numbers the immediate bits from the MSB.  */
+            v |= ((imm >> (7 - idx)) & 1) << bit;
+        }
+        r[i] = v;
+    }
+    return r;
+}
+
+static void check(v16u8 d, v16u8 expected)
+{
+    for (int i = 0; i < 16; i++) {
+        assert(d[i] == expected[i]);
+    }
+}
+
+int main(void)
+{
+    v16u8 a, b, c, expected;
+
+    /* Each bit position in a byte exercises a different A/B/C combination.  */
+    for (int i = 0; i < 16; i++) {
+        a[i] = 0xf0 & (i * 0x11);
+        b[i] = 0xcc & (i * 0x11);
+        c[i] = 0xaa & (i * 0x11);
+    }
+
+    for (unsigned imm = 0; imm < 256; imm++) {
+        expected = xxe_model(a, b, c, imm);
+        check(xxe_distinct(a, b, c, imm), expected);
+        check(xxe_alias_a(a, b, c, imm), expected);
+        check(xxe_alias_b(a, b, c, imm), expected);
+        check(xxe_alias_c(a, b, c, imm), expected);
+    }
+
+    return 0;
+}
diff --git a/tests/tcg/ppc64/meson.build b/tests/tcg/ppc64/meson.build
index fb0bb7fa56b..cf8eea1e15f 100644
--- a/tests/tcg/ppc64/meson.build
+++ b/tests/tcg/ppc64/meson.build
@@ -27,6 +27,7 @@ tests += {
   '../ppc64/signal_save_restore_xer.c': {},
   '../ppc64/test-aes.c': {},
   '../ppc64/vector.c': {'cc_feat': 'power10', 'qemu_args': ['-cpu', 'POWER10']},
+  '../ppc64/xxeval.c': {'cc_feat': 'power10', 'qemu_args': ['-cpu', 'POWER10']},
   '../ppc64/vsx_f2i_nan.c': {'cc_feat': 'power8'},
   '../ppc64/xxspltw.c': {},
   '../multiarch/sha512.c': {
-- 
2.98.0



