Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F36606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G+eHoLhH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZB5ZIItn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIoC-0002cY-NC; Wed, 23 Dec 2026 04:38:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoA-0002bj-F5
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:54 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo8-0001G9-0D
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:54 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN966n4985999
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=2XDB+7wcYIx
 6oDARgiGq6FurkOrATD7ST5ZiLPea/84=; b=G+eHoLhH15N13+lIZPxCAu2Ew7e
 JNNFMikqEPFUHc0HYCUo0vD9MLLDMfCl4PRGZ02QuSJt4ezn/LtDVJeR58YxVIER
 LcjaULVSbdd3mv8Tx8uL7QqMpjqBz1k8mIvAOLBQyfA1LXl2sMrDD/0PG1KDr/R6
 tQXdG3ZaFJXi7MTULrXIlBCsVihRq2nY4D6CUCV9M9Ze+qwb+vuXkSiAJmCptQKo
 NSooMHEeMPvyIM+/Tg/yL+6gdvr4rCCtnUq0Iz88iMo/PXgmjNr+G+IYTOuSzVvX
 tPJjGBXRIAHSwu53NDZ/V5FmZb2BaSershzvSQUwqbSSeF+/AMQm6YCn1QA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbceg47t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9538d0fc59aso347071585a.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018730; x=1798623530; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2XDB+7wcYIx6oDARgiGq6FurkOrATD7ST5ZiLPea/84=;
 b=ZB5ZIItnd/2frLHbplNJ2XzxsbMJjTTO/Qz2FdqmciVNMdl+t7R0HR5JvW/Qw7dEp0
 1LfFdQFYEzNScKEj9DSHR/3TE16cctJVwRfmaFQ+swJtgSQkrt5RYmsThbhAm0rlS0ar
 3OpXs0/Z2xxEZThXRbakxSnCMHGyO94UEkfgolXPlRbzjkxv2YldaNDC3Nmsu1TNjW2C
 csmQYi6hwWccXWaYHGTQwh0TCJopWDB6+eBGjkBbneCoGGD1c/13q2G5/J4+rzwJuPjk
 B+Jx8ugB4RQffdRNp8gRnxOlwq8AIbEAhHDGuNGdrx/uAztgs91mH3/c72fQgUyceSvd
 x/PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018730; x=1798623530;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2XDB+7wcYIx6oDARgiGq6FurkOrATD7ST5ZiLPea/84=;
 b=swRyxLhpZf7sLAuMS7E7oIHtmi9LhE31yOORS68smc5QZZzhqvenEphxw9dEZPrk0W
 XyzHYAB4BmGsDIH0wH8+1usPabzX77n+KDJGFsCRYH9K8u9X+ArEJEMfwQlW+G1R/4Om
 B8ZI2wziLF/bKl4SumKbH5ef2yLhMO2UYUMvUtV0Ia4L+hkbqQ0sRvvUpF5jFEyOP/dp
 H0o0q2Ey0E0ALpHYg+4qQm6dOaKNjqJ8nPPx+V/c1B8SpvvP5tXZNAdISl9WhwXbSoJI
 1OQyQ4Os8Cmusmx25UfybRru1PFwriUXKe9lidQrkgUJ6kdpoihkK6xk0Lm8R4efQsDd
 DNjA==
X-Gm-Message-State: AB4q+uEaroxsydMT0gAbe9/s7X+13bBnuen2VG9HjwGLtUPwT8DnqK5T
 gZBetiOMgnyOawzMKjVK49yQumd6KQ5FLpwbGyk6B8qUrdG8eGTpzxFpxQRzsiM6Dp4vfUba+2L
 yl5gWSi4XcMMmUw6hyQ7uDXndEdWfSuUGgzIlkqZowQHer6doKPz0hx5W9KdNInvimQ==
X-Gm-Gg: AZFdTZeUbqdlh3BP7fO0hDdivs1Jd9djDg3Wj/AlqfCFsrGssw/CC95vBXSoRyWV50U
 LwhMq4C1GW9W1amKCN6ATwULs0/tzxFe8WvESU9H2031Y4w0ls55Z21VN/EhWR3o1nN8US/HWKC
 oXvextVdKy+4gxH+xO+f6LqX0yGVFViYZGAjf57vTOA4Xv8LunC3tJ8RqupwAmBscWEXPd1vh5U
 tqWym2djJjdUtWSDVzf2bDkJUJARWyaf2PIS7UtDIOkzp+KqOy60CnWrNjlnvjO9L+PCS+OKEuS
 0Dx9bTDTRYEczwhWdPnTCgQlUWuv/u0J8d4tmxW+lPvpprilDVYljrvDlDfTqgwYcsp/1hUti+e
 GbRO6yubJFIedeOrMOoCQzqqXWs9Tj9Kbs9MbdwfkTm8Auueq+gV8V5aF7ipfM3ekj6+B8bNuX8
 wOi3Z9sAsiCmnJUyCP7t8=
X-Received: by 2002:a05:620a:4002:b0:94a:cd97:52d9 with SMTP id
 af79cd13be357-9562b2686bamr904860085a.27.1798018729651; 
 Wed, 23 Dec 2026 01:38:49 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94a:cd97:52d9 with SMTP id
 af79cd13be357-9562b2686bamr904857085a.27.1798018729263; 
 Wed, 23 Dec 2026 01:38:49 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:48 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 08/12] target/riscv: fix sstatus r/w mask
Date: Wed, 23 Dec 2026 06:38:19 -0300
Message-ID: <20261223093824.55556-9-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2b96aa cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=FNUSB4Eeh7WINj67UZQA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: m9tqDQKhp9-yR7UMxx81SGIatytu3U29
X-Proofpoint-GUID: m9tqDQKhp9-yR7UMxx81SGIatytu3U29
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXxPkrI3PRxkLb
 MrPXsoTcsGXc6d9D7Py8w+PCys18SSyHschUoX5ULilzBTH4rHd3r5MJraNb5lEP08QtYdF7MUq
 wLkN97HgIP/BIgZM5r74tGRee+zDatM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX/5dYU0mCea5Q
 DsnS2QTbghxI7pwlLaXH/GscbTKZhQAv366Lty5pkp39i7bReBV+K5R7KDKSAfrdeLiDV/b+nxP
 JgkXjPMaiJ4yp5+slWHrKNee9nfHc8rMMgobQgHqls6zylqc/KJ61sCfaNZ6EDduHaVDM4OGSpz
 C5mzzaAJkmN54lv5aTgIGBo3ToMkV4XBduVNgAw1SJr/4gqMXOw0NdBO7uiud3WjAuIg1NEt+9g
 LaLPR28ytRVxS4Wqtn0IkiV2lvG25syCvm1dfMF/VUfUHdQPc/WACq3s7yqPoTaF0OuMMmJhqkb
 ND+U+8KG1Y59dnLcAXb5zNaFIdsdcPdFl8vcDAaBcCoJMZ9gKS1eMMmuaQeqt6TRNvj7hkqSF3m
 3hyRLIAJJMDkauZJ2sZMG+MLvF9RMknQTiBkUwia17CF0v7t2JSMz/boDjZ/uuCEPNKy1dIgggg
 ifgeVhrfYonuicHaiWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sstatus r/w mask is using a deprecated layout.  Starting in priv ver
1.12:

- Bit 0 (STATUS_UIE) is now WPRI;
- Bit 4 (SSTATUS_UPIE) is now WPRI;
- Bit 6 (STATUS_UBE) was introduced.

Since we support priv versions 1.10 and 1.11 we can't get rid of
sstatus_v1_10_mask.  Add a helper that fetches the right mask based on
the current running priv version.

Found while working in a vsstatus bug fix.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/cpu_bits.h |  1 +
 target/riscv/tcg/csr.c  | 21 ++++++++++++++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index 1c3b500888..cd2d51da84 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -699,6 +699,7 @@ typedef enum {
 #define SSTATUS_MXR         0x00080000
 #define SSTATUS_SPELP       MSTATUS_SPELP   /* zicfilp */
 #define SSTATUS_SDT         MSTATUS_SDT
+#define SSTATUS_UBE         BIT(6) /* Added in priv-1.12 */
 
 #define SSTATUS64_UXL       0x0000000300000000ULL
 
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index e1043bfa20..52752f0610 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1933,6 +1933,10 @@ static const target_ulong sstatus_v1_10_mask = SSTATUS_SIE | SSTATUS_SPIE |
     SSTATUS_UIE | SSTATUS_UPIE | SSTATUS_SPP | SSTATUS_FS | SSTATUS_XS |
     SSTATUS_SUM | SSTATUS_MXR | SSTATUS_VS;
 
+static const target_ulong sstatus_mask = SSTATUS_SIE | SSTATUS_SPIE |
+    SSTATUS_UBE | SSTATUS_SPP | SSTATUS_VS | SSTATUS_FS | SSTATUS_XS |
+    SSTATUS_SUM | SSTATUS_MXR;
+
 /*
  * Spec allows for bits 13:63 to be either read-only or writable.
  * So far we have interrupt LCOFIP in that region which is writable.
@@ -1972,6 +1976,15 @@ typedef enum {
     AIA_SSAIA,
 } AIAExt;
 
+static target_ulong riscv_sstatus_rw_mask(CPURISCVState *env)
+{
+    if (env->priv_ver <= PRIV_VERSION_1_11_0) {
+        return sstatus_v1_10_mask;
+    }
+
+    return sstatus_mask;
+}
+
 /*
  * This function can be extended later to configure mask for standard local
  * interrupt bits 14 and 15, once those get defined in the Priv Spec.
@@ -4379,8 +4392,9 @@ static RISCVException rmw_mviph(CPURISCVState *env, int csrno,
 static RISCVException read_sstatus_i128(CPURISCVState *env, int csrno,
                                         Int128 *val)
 {
-    uint64_t mask = sstatus_v1_10_mask;
+    uint64_t mask = riscv_sstatus_rw_mask(env);
     uint64_t sstatus;
+
     if (env->xl != MXL_RV32 || env->debugger) {
         mask |= SSTATUS64_UXL;
     }
@@ -4399,7 +4413,8 @@ static RISCVException read_sstatus_i128(CPURISCVState *env, int csrno,
 static RISCVException read_sstatus(CPURISCVState *env, int csrno,
                                    target_ulong *val)
 {
-    target_ulong mask = (sstatus_v1_10_mask);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
+
     if (env->xl != MXL_RV32 || env->debugger) {
         mask |= SSTATUS64_UXL;
     }
@@ -4418,7 +4433,7 @@ static RISCVException read_sstatus(CPURISCVState *env, int csrno,
 static RISCVException write_sstatus(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
-    target_ulong mask = (sstatus_v1_10_mask);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
 
     if (env->xl != MXL_RV32 || env->debugger) {
         if ((val & SSTATUS64_UXL) != 0) {
-- 
2.43.0


