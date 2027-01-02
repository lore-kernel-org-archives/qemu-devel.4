Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DA9606A689
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l2rMWobQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvd6-0008QQ-2w; Sat, 02 Jan 2027 04:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvd2-0008LT-G4
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:24 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcz-00010m-Bv
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:24 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso10911409eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882940; x=1799487740;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eW5dWcvSqzxs1v3kcb8M/Ms8zxuEcROpZv+LQxwI/pk=;
 b=l2rMWobQX3w4omXEJLu9tS5v3M/pHTZhP1VIHPSqSFHALTvMys30RLBqrtWzF8qbmh
 VepJ9O8l9+OZ9/wpa18KRI3TB9bs81kObEZiRajLu56+WaT4DS1mTvxugEeNSU2Wbqh7
 N56TflgoDcQhnLKMPJkuMUguKuiSaMSjBL1H8T5Sz383ZRkCWGulBBHBh/ylavviOjnw
 fFlkAg8h1QvZLWp2fhHpB/f6NpuGRs2WheQQsAR78CyfhXlEpic9YISl4D+D0gRLATYE
 z/y7SExl0nDQXrnAatwt12fYehHDMk4x4IX5ElvzV65YvuUAaTVTrLxDHILyZWipSvAe
 iACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882940; x=1799487740;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eW5dWcvSqzxs1v3kcb8M/Ms8zxuEcROpZv+LQxwI/pk=;
 b=RlJ4usBd2bFxgo1XQVOqzmbv+INHP/BZKVkuMYLb6SJ6r0PBbNPTXOz4rsTxtnx88a
 UUSiTq1EjqDFwOg2LEgEX20Tfb78CVj1QnzBeBy7ZzDf8/T8ldTmKMkYJMImkiHzKUcO
 1gUAN7cR2+VTka7PDKh4PqG/WjHTEaZIJDZv1uzXGq/eCs+WjnDNlZu8Czm1Ipoen7pb
 s+XVeHNCQFTGbou1SbNaPVtWQKCVNYmYJkaG/cNFIuHQCeSNGoVS4ObvB7rwt4+IfYdV
 y2af61YmxPmOX+ZysohpJlzlKH7ZqTHO7vaaEvvOcekm1a7ubeZoxGUvd5So2A9R9dQi
 i66A==
X-Gm-Message-State: AB4q+uEwEyAWo/l8dm8o/kCdOypHdiUyRFUtX64Zne//Q2I+s7eIjlxt
 unp3hdunkCL3Jn6i8NwtLwFfG9CCfwkr7MTAFKhuVYgD8ka8vBXLymhK0LtK6XGXA0NzSeQtz4/
 hzIwiWSQ=
X-Gm-Gg: AZFdTZfJQW2EgLY+LdI2TS8mpi3taSoYzpU8LqeB0tDbD4Wl9iJ6aI5ilWldwB0DJRI
 qPJphByJYp2aIVMKRWUSuvFzIlBkTXttDav1VX2Zj3dV7+e5aZVp/ccVqTSZYu2Bz/Rl+HLkbiW
 9FnmumzOAJu1S8wW8AzFNKH4dh+F9vWqPx2fKy+ulhgyfsQvfl5OTYUJK0VK5Q+3452g2BoIDYZ
 TCP2vd6y4LPqvQDoVmdcjifzq2qkzgtQ7dUCDuhKcw3fsdFDyT5Y0+d3vgXP7wUlmUGTDodpKmB
 ZjZH7Uch/GwO6wZoU1NwqlL07+Ej5jcfeavpuvhSdjjRpGJLWRPgn/FtpV0tWQDim+KAl4nwnMN
 3wmXnV3mqQtW8uVCkNmXGYo4Fu0eEkU2inzBd/jrQz8DjQ/FHY/ZXtJODzWjkzSdKexZLHaRCcZ
 kQ6VrT6Fd31OIe+dIQB0Dr35W1kf9+9Ff+rJhWCzQOZUgIYrbDrVdoGmZyetI/yM3eroiGBULm6
 3qnNOHh7OhivwGF8RKxAhyTTKu4+6Cn25UJpjDv+RFbC4YVeHKn2IOsFhEzXcxHh7BIMlo6ycoU
 oxSudImcsOt7+LrWWObAi3yy9OOJ3jAvSxvqUqd74RKjUqH5w6NAfoM=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38b27880f0dmr49455821eec.31.1798882939586; 
 Sat, 02 Jan 2027 01:42:19 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 87/88] target/arm: Provide exact region bounds from
 get_phys_addr_pmsav7
Date: Sat,  2 Jan 2027 20:32:58 +1100
Message-ID: <20270102093259.2313570-88-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/ptw.c | 344 ++++++++++++++++++++++++-----------------------
 1 file changed, 176 insertions(+), 168 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 3469ad1ee2..f768dcb016 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2779,20 +2779,16 @@ static bool get_phys_addr_pmsav7(CPUARMState *env,
                                  ARMMMUFaultInfo *fi)
 {
     ARMCPU *cpu = env_archcpu(env);
-    int n;
     ARMMMUIdx mmu_idx = ptw->in_mmu_idx;
-    bool is_user = regime_is_user(mmu_idx);
-    bool secure = arm_space_is_secure(ptw->in_space);
-    uint32_t rsize_min = 1;
+    int rsize_min = 1;
+    int rsize_max = 32;
 
     if (arm_feature(env, ARM_FEATURE_M)) {
         rsize_min = arm_feature(env, ARM_FEATURE_V7) ? 4 : 7;
+        /* PPB region is the first 1MB of 0xe0000000 */
+        rsize_max = (address & 0xf0000000) == 0xe0000000 ? 20 : 28;
     }
 
-    result->f.phys_addr = address;
-    result->f.lg_page_size = TARGET_PAGE_BITS;
-    result->f.prot = 0;
-
     if (regime_translation_disabled(env, mmu_idx, ptw->in_space) ||
         m_is_ppb_region(env, address)) {
         /*
@@ -2803,168 +2799,180 @@ static bool get_phys_addr_pmsav7(CPUARMState *env,
          * which always does a direct read using address_space_ldl(), rather
          * than going via this function, so we don't need to check that here.
          */
-        get_phys_addr_pmsav7_default(env, mmu_idx, address, result);
-    } else { /* MPU enabled */
-        for (n = (int)cpu->pmsav7_dregion - 1; n >= 0; n--) {
-            /* region search */
-            uint32_t base = env->pmsav7.drbar[n];
-            uint32_t rsize = extract32(env->pmsav7.drsr[n], 1, 5);
-            uint32_t rmask;
-            bool srdis = false;
-
-            if (!(env->pmsav7.drsr[n] & 0x1)) {
-                continue;
-            }
-
-            if (rsize < rsize_min) {
-                qemu_log_mask(LOG_GUEST_ERROR,
-                              "DRSR[%d]: invalid Rsize field 0x%x\n",
-                              n, rsize);
-                continue;
-            }
-
-            rsize++;
-            rmask = (1ull << rsize) - 1;
-
-            if (base & rmask) {
-                qemu_log_mask(LOG_GUEST_ERROR,
-                              "DRBAR[%d]: 0x%" PRIx32 " misaligned "
-                              "to DRSR region size, mask = 0x%" PRIx32 "\n",
-                              n, base, rmask);
-                continue;
-            }
-
-            if (address < base || address > base + rmask) {
-                /*
-                 * Address not in this region. We must check whether the
-                 * region covers addresses in the same page as our address.
-                 * In that case we must not report a size that covers the
-                 * whole page for a subsequent hit against a different MPU
-                 * region or the background region, because it would result in
-                 * incorrect TLB hits for subsequent accesses to addresses that
-                 * are in this MPU region.
-                 */
-                if (ranges_overlap(base, rmask,
-                                   address & TARGET_PAGE_MASK,
-                                   TARGET_PAGE_SIZE)) {
-                    result->f.lg_page_size = 0;
-                }
-                continue;
-            }
-
-            /* Region matched */
-
-            if (rsize >= 8) { /* no subregions for regions < 256 bytes */
-                int i, snd;
-                uint32_t srdis_mask;
-
-                rsize -= 3; /* sub region size (power of 2) */
-                snd = ((address - base) >> rsize) & 0x7;
-                srdis = extract32(env->pmsav7.drsr[n], snd + 8, 1);
-
-                srdis_mask = srdis ? 0x3 : 0x0;
-                for (i = 2; i <= 8 && rsize < TARGET_PAGE_BITS; i *= 2) {
-                    /*
-                     * This will check in groups of 2, 4 and then 8, whether
-                     * the subregion bits are consistent. rsize is incremented
-                     * back up to give the region size, considering consistent
-                     * adjacent subregions as one region. Stop testing if rsize
-                     * is already big enough for an entire QEMU page.
-                     */
-                    int snd_rounded = snd & ~(i - 1);
-                    uint32_t srdis_multi = extract32(env->pmsav7.drsr[n],
-                                                     snd_rounded + 8, i);
-                    if (srdis_mask ^ srdis_multi) {
-                        break;
-                    }
-                    srdis_mask = (srdis_mask << i) | srdis_mask;
-                    rsize++;
-                }
-            }
-            if (srdis) {
-                continue;
-            }
-            if (rsize < TARGET_PAGE_BITS) {
-                result->f.lg_page_size = rsize;
-            }
-            break;
-        }
-
-        if (n == -1) { /* no hits */
-            if (!pmsav7_use_background_region(cpu, mmu_idx, secure, is_user)) {
-                /* background fault */
-                fi->type = ARMFault_Background;
-                return false;
-            }
-            get_phys_addr_pmsav7_default(env, mmu_idx, address, result);
-        } else { /* a MPU hit! */
-            uint32_t ap = extract32(env->pmsav7.dracr[n], 8, 3);
-            uint32_t xn = extract32(env->pmsav7.dracr[n], 12, 1);
-
-            if (m_is_system_region(env, address)) {
-                /* System space is always execute never */
-                xn = 1;
-            }
-
-            if (is_user) { /* User mode AP bit decoding */
-                switch (ap) {
-                case 0:
-                case 1:
-                case 5:
-                    break; /* no access */
-                case 3:
-                    result->f.prot |= PAGE_WRITE;
-                    /* fall through */
-                case 2:
-                case 6:
-                    result->f.prot |= PAGE_READ | PAGE_EXEC;
-                    break;
-                case 7:
-                    /* for v7M, same as 6; for R profile a reserved value */
-                    if (arm_feature(env, ARM_FEATURE_M)) {
-                        result->f.prot |= PAGE_READ | PAGE_EXEC;
-                        break;
-                    }
-                    /* fall through */
-                default:
-                    qemu_log_mask(LOG_GUEST_ERROR,
-                                  "DRACR[%d]: Bad value for AP bits: 0x%"
-                                  PRIx32 "\n", n, ap);
-                }
-            } else { /* Priv. mode AP bits decoding */
-                switch (ap) {
-                case 0:
-                    break; /* no access */
-                case 1:
-                case 2:
-                case 3:
-                    result->f.prot |= PAGE_WRITE;
-                    /* fall through */
-                case 5:
-                case 6:
-                    result->f.prot |= PAGE_READ | PAGE_EXEC;
-                    break;
-                case 7:
-                    /* for v7M, same as 6; for R profile a reserved value */
-                    if (arm_feature(env, ARM_FEATURE_M)) {
-                        result->f.prot |= PAGE_READ | PAGE_EXEC;
-                        break;
-                    }
-                    /* fall through */
-                default:
-                    qemu_log_mask(LOG_GUEST_ERROR,
-                                  "DRACR[%d]: Bad value for AP bits: 0x%"
-                                  PRIx32 "\n", n, ap);
-                }
-            }
-
-            /* execute never */
-            if (xn) {
-                result->f.prot &= ~PAGE_EXEC;
-            }
-        }
+        goto do_default;
     }
 
+    /* MPU enabled */
+    for (int n = (int)cpu->pmsav7_dregion - 1; n >= 0; n--) {
+        /* region search */
+        uint32_t base, rmask, ap, xn;
+        int prot, rsize;
+
+        if (!(env->pmsav7.drsr[n] & 0x1)) {
+            continue; /* disabled */
+        }
+
+        rsize = extract32(env->pmsav7.drsr[n], 1, 5);
+        if (rsize < rsize_min) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "DRSR[%d]: invalid Rsize field 0x%x\n",
+                          n, rsize);
+            continue;
+        }
+
+        rsize++;
+        rmask = (1ull << rsize) - 1;
+
+        base = env->pmsav7.drbar[n];
+        if (base & rmask) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "DRBAR[%d]: 0x%" PRIx32 " misaligned "
+                          "to DRSR region size, mask = 0x%" PRIx32 "\n",
+                          n, base, rmask);
+            continue;
+        }
+
+        if ((base ^ address) & ~rmask) {
+            /*
+             * Address not in this region.
+             * Search for the minimum larger rsize which would overlap
+             * this base.  This is used to restrict any later matching
+             * region to avoid incorrect TLB hits for subsequent
+             * accesses to addresses that are in this MPU region.
+             */
+            for (int i = rsize + 1; i < rsize_max; ++i) {
+                uint32_t test = 1u << i;
+                if (((base ^ address) & test) == 0) {
+                    rsize_max = i - 1;
+                    break;
+                }
+            }
+            continue;
+        }
+
+        /* Region matched */
+
+        if (rsize >= 8) {
+            /* Subregions apply to regions >= 256 bytes */
+            int snd = ((address - base) >> rsize) & 0x7;
+
+            if (extract32(env->pmsav7.drsr[n], snd + 8, 1)) {
+                continue; /* subregion disabled */
+            }
+
+            rsize -= 3; /* sub region size (power of 2) */
+
+            for (int i = 2; i <= 8 && rsize < rsize_max; i *= 2) {
+                /*
+                 * This will check in groups of 2, 4 and then 8, whether
+                 * the subregion bits are consistent. rsize is incremented
+                 * back up to give the region size, considering consistent
+                 * adjacent subregions as one region.
+                 */
+                int snd_rounded = snd & ~(i - 1);
+                uint32_t srdis_multi = extract32(env->pmsav7.drsr[n],
+                                                 snd_rounded + 8, i);
+                if (srdis_multi) {
+                    break; /* some subregion disabled */
+                }
+                rsize++;
+            }
+        }
+
+        /* Bound the region size vs previous mismatches. */
+        rsize = MIN(rsize, rsize_max);
+        rmask = (1ull << rsize) - 1;
+
+        ap = extract32(env->pmsav7.dracr[n], 8, 3);
+        xn = extract32(env->pmsav7.dracr[n], 12, 1);
+
+        if (m_is_system_region(env, address)) {
+            /* System space is always execute never */
+            xn = 1;
+        }
+
+        prot = 0;
+        if (result->f.attrs.user) {
+            /* User mode AP bit decoding */
+            switch (ap) {
+            case 0:
+            case 1:
+            case 5:
+                break; /* no access */
+            case 3:
+                prot |= PAGE_WRITE;
+                /* fall through */
+            case 2:
+            case 6:
+                prot |= PAGE_READ | PAGE_EXEC;
+                break;
+            case 7:
+                /* for v7M, same as 6; for R profile a reserved value */
+                if (arm_feature(env, ARM_FEATURE_M)) {
+                    prot |= PAGE_READ | PAGE_EXEC;
+                    break;
+                }
+                /* fall through */
+            default:
+                qemu_log_mask(LOG_GUEST_ERROR,
+                              "DRACR[%d]: Bad value for AP bits: 0x%"
+                              PRIx32 "\n", n, ap);
+            }
+        } else {
+            /* Priv. mode AP bits decoding */
+            switch (ap) {
+            case 0:
+                break; /* no access */
+            case 1:
+            case 2:
+            case 3:
+                prot |= PAGE_WRITE;
+                /* fall through */
+            case 5:
+            case 6:
+                prot |= PAGE_READ | PAGE_EXEC;
+                break;
+            case 7:
+                /* for v7M, same as 6; for R profile a reserved value */
+                if (arm_feature(env, ARM_FEATURE_M)) {
+                    prot |= PAGE_READ | PAGE_EXEC;
+                    break;
+                }
+                /* fall through */
+            default:
+                qemu_log_mask(LOG_GUEST_ERROR,
+                              "DRACR[%d]: Bad value for AP bits: 0x%"
+                              PRIx32 "\n", n, ap);
+            }
+        }
+
+        /* execute never */
+        if (xn) {
+            prot &= ~PAGE_EXEC;
+        }
+
+        result->f.itree.start = address & ~rmask;
+        result->f.itree.last = address | rmask;
+        result->f.ftree.start = result->f.itree.start;
+        result->f.ftree.last = result->f.itree.last;
+        result->f.phys_addr = result->f.itree.start;
+        result->f.lg_page_size = rsize;
+        result->f.prot = prot;
+        goto done;
+    }
+
+    /* No hits */
+    if (!pmsav7_use_background_region(cpu, mmu_idx, result->f.attrs.secure,
+                                      result->f.attrs.user)) {
+        /* background fault */
+        fi->type = ARMFault_Background;
+        return false;
+    }
+
+ do_default:
+    get_phys_addr_pmsav7_default(env, mmu_idx, address, result);
+
+ done:
     fi->type = ARMFault_Permission;
     fi->level = 1;
     return (ptw->in_prot_check & ~result->f.prot) == 0;
-- 
2.53.0


