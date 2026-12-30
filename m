Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6F8606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 23:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=WzXYWI+9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj3QK-0003ZS-1B; Wed, 30 Dec 2026 18:49:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xj3QI-0003ZD-7H; Wed, 30 Dec 2026 18:49:38 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.55])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xj3QD-0008SV-Ll; Wed, 30 Dec 2026 18:49:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798674565;
 bh=Gb4hHFJUdi3F2EPuITrOFuV5za72jQzb0AIJScOQPUM=;
 h=From:To:Cc:Subject:Date;
 b=WzXYWI+9vCX7Cq2BcUTzXeg9Zc2DZ/edE6vOxqK6ADNSOMCIfUAejqGewJfHXsyO2
 aIXECXjpXw25NDBiBTBIUKAgmYbnar85Vz8+4z52No1QdgfO/srbhsIgCeS7+5eJfC
 gKWAQOglrbtDFP0MnizSA+r9yfaKxDW7fasgB0F8=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C0DB682F; Thu, 31 Dec 2026 07:48:13 +0800
X-QQ-mid: xmsmtpt1798674493th3lc93fs
Message-ID: <tencent_7BDE74E0385708AE9C67D0F8F6EAAC1E680A@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GJsJaj6h1FDPBvJHyl0jQZTNP622WoYXQxTwtZD+HYSmsBXHFf7
 PqMqIHPEN96G7xAu7I8enaaDik0Gix6HCX90yvYWL6H9zSA13m4HXKvBJS71X+dUS4GS1TQXKmCP
 F7s2gqu2/V3tNRvorHPd1leWvMzUz85vRBYwBEpGGKWDrMeHt2MaJFL0fROnW1kCv72iQgsk+DR9
 6Gb1TPCMY9Mnrl7F1x307ZQ3SBFffcx3g2Q0HwnJK7ulBZw/K7YFUVPiX0uw348WnZc6a+Fgwe3W
 fvBkHpF0poyXIIHnpee1kKhYfFddxW3iGPiPAMlkZbK/uP2ohXeRa2ADxtBmomDVsOAiCJbaVOti
 KKaRCdorO3XsRpeAHQX5RaTSyPpzMs6lc/GGZ8dTPOTuh7+uRnbluqBJ6JTKVOCmCQZzUhIf+qFo
 QYVOaTa4LMTu0VNz6AbnU4oDV1trsP2+c40nl5DGn2h4ALXN6Av2wEVtrxJ2BSsuryAg6iUewgYX
 yj3Dm960lbjlUkrtALp1qztECUn+dzdwqcNKQ+B52Q7TEHS2GHzKyHcAJFV2mccnhChYybJ8jbYH
 KmAGADstmqGUzzWJphwkoRfi1kYP6q7gz9lKZ+d+prnZLzQdtkh6FIRbYwLdzEHifPIuEjS18stb
 t7V8cYYztO47s2krU/KLkilhW4kLD15LkBExC9RY2R9RnGkfXpqL0hvrQ4kB4J44HKFjIrlxfYj3
 +rt86E/T+k13UVEENoPKBOrXKt4902iC5iaamGp5FgYfZCKQ5g+syl1dyggxA13KKFUXXg0cSdXx
 IQlM/YatmESzU+2pt9BtiKsv1me+3Ve5Fj+1C7JUEqnPf0UmYa9ktM4bFoBfzcyXRLO51MY/mh0x
 FB/YfWiEzaNnTzvVLiIJ1MOMuPvwH2DoRM1S3hNrpbCTFMhGKGvdtrwMaZLEfdV2FdgPx/XIDeeV
 rnqTGmGSxVCi+DiVmgwbDA1ZLbbT6eliFm8jdiiPW5C3/PLabSnIeerjsuAzjdQF/JrTxhY9U8eq
 pRhPyfI0WHXYIDimMQHqoY0acg5rOdB8QtCqpN0YgF3jGQGoiHOblIeTl/kCbG7wR0MaOoo5c4h6
 90n7rr+ylqLqWPnS3+lWimv4gAbg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-USESPAMBG: true
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-s390x@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH] target/s390x: Fix CSST with a one-byte store
Date: Wed, 30 Dec 2026 18:48:13 -0500
X-OQ-MSGID: <20261230234813.26801-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.55;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: 49
X-Spam_score: 4.9
X-Spam_bar: ++++
X-Spam_report: (4.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_PBL=3.335, RCVD_IN_SBL_CSS=3.335, RCVD_IN_XBL=0.375,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CSST with store characteristic 0 stores one byte. This is a valid form of
the instruction, but QEMU crashes with an assertion failure, because its
runtime alignment check does not handle this case.

do_csst() uses extract32() to take the lowest sc bits of the address and
tests whether they are 0. For one byte, sc is 0, and extract32() does not
accept a length of 0. So the assertion fails, although the address is
fine.

Calculate the same thing with a mask. For one byte, the mask is 0, so the
result is always 0. Extend the test to stores of 1, 2, 4 and 8 bytes.

Fixes: dc95b31dac65 ("target/s390x: fix CSST decoding and runtime alignment check")
AI-used-for: code(partial), tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 target/s390x/tcg/mem_helper.c |  2 +-
 tests/tcg/s390x/csst.c        | 22 ++++++++++++++++++----
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/target/s390x/tcg/mem_helper.c b/target/s390x/tcg/mem_helper.c
index baf0742..ab82335 100644
--- a/target/s390x/tcg/mem_helper.c
+++ b/target/s390x/tcg/mem_helper.c
@@ -1802,7 +1802,7 @@ static uint32_t do_csst(CPUS390XState *env, uint32_t r3, uint64_t a1,
     }
 
     /* Sanity check the alignments.  */
-    if (extract32(a1, 0, fc + 2) || extract32(a2, 0, sc)) {
+    if (extract32(a1, 0, fc + 2) || (a2 & ((1 << sc) - 1))) {
         goto spec_exception;
     }
 
diff --git a/tests/tcg/s390x/csst.c b/tests/tcg/s390x/csst.c
index 084d80a..bc62b2d 100644
--- a/tests/tcg/s390x/csst.c
+++ b/tests/tcg/s390x/csst.c
@@ -1,7 +1,7 @@
 #include <stdint.h>
 #include <unistd.h>
 
-int main(void)
+static int test_csst(unsigned int sc)
 {
     uint64_t parmlist[] __attribute__((aligned(16))) = {
         0xfedcba9876543210ull,
@@ -12,10 +12,11 @@ int main(void)
     uint64_t op1 = 0x0123456789abcdefull;
     uint64_t op2 = 0;
     uint64_t op3 = op1;
+    uint64_t flags = (sc << 8) | 1;
     uint64_t cc;
 
     asm volatile(
-        "    lghi %%r0,%[flags]\n"
+        "    lgr %%r0,%[flags]\n"
         "    la %%r1,%[parmlist]\n"
         "    csst %[op1],%[op2],%[op3]\n"
         "    ipm %[cc]\n"
@@ -23,7 +24,7 @@ int main(void)
           [op2] "+m" (op2),
           [op3] "+r" (op3),
           [cc] "=r" (cc)
-        : [flags] "K" (0x0301),
+        : [flags] "r" (flags),
           [parmlist] "m" (parmlist)
         : "r0", "r1", "cc", "memory");
     cc = (cc >> 28) & 3;
@@ -35,9 +36,22 @@ int main(void)
         write(1, "bad op1\n", 8);
         return 1;
     }
-    if (op2 != parmlist[2]) {
+    if (op2 != parmlist[2] << (64 - (8 << sc))) {
         write(1, "bad op2\n", 8);
         return 1;
     }
     return 0;
 }
+
+int main(void)
+{
+    unsigned int sc;
+
+    /* Store 1, 2, 4 and 8 bytes. */
+    for (sc = 0; sc <= 3; sc++) {
+        if (test_csst(sc)) {
+            return 1;
+        }
+    }
+    return 0;
+}


