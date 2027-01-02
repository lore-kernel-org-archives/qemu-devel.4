Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19F0606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=smHFNSHa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYf-0006vd-EN; Sat, 02 Jan 2027 04:37:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYU-0006Ry-KH
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:44 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYR-0004Og-3u
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:40 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so12367823c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882657; x=1799487457;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=koiu2feJbUSP0Vwkb7iC2xfLUzX4Ggyo+Qv2ONt28Zk=;
 b=smHFNSHabEpyZ4VWFDvSZIbJJbWH8Z31nA5sk2JUlko5WCl0VQpG78HBG4QJplllY1
 CbiehWJTxy+3WTuslD5u0vutwbXex1A0A/f97gtd6fnOAYyu/mILddg7b7MlSVkF126c
 dda1lXwgWOrR5uRmbMfUJ2LCMqbb/1dFB9hF3PjlvbdBDN15/5ikBrHxUfiTVG9058Iw
 piaa9CYH2/ZwnzJOoLh+PMVYM8NM93Hz5SfceOunk5TgLeTYxNS+xbHxnLuOlaUaCu1D
 4UiB5jHhrb4sXsGS26rc/GHTZm6NUrLQh+CdEhusSF1inErN0dS/zp0dh0PRVm8MOjbO
 nt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882657; x=1799487457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=koiu2feJbUSP0Vwkb7iC2xfLUzX4Ggyo+Qv2ONt28Zk=;
 b=b088e9+buYrMKPhlK72hGCaWbeSz7wp3quuzsdXOLyyHL5rqBURVenkBxu+UzNNFkW
 fkgc93ToATZ1zxE8xVcJHWUYWlig0JsE7FI9WG7Y7JRHjwFiKiE0d/nD03nwzeiP3CLz
 8uviTxCLyMTvHnmyrhZPLF/YsXSJzR3RtxvhvrdliLugFtZTgE0xJKuqcOVDhKjyqzsa
 tEw8+eVuFFp2roqgfEbJsFv2AhId2JtZbk+tlo0SrF/ZR0H54y2735nsYI4XOkN32tO0
 NZDdhHU6yQYVX5Xq6pB3T3fzQ/x/B+ioDkOjhPfG6A4FwU52QBBrI7L8B/EQo50+ig6D
 FhVA==
X-Gm-Message-State: AB4q+uG9x/bvFUiSNIrvvPszRcqGxQZzehmNw4OrjWH8q0QIUgl8rq51
 EciiI8Hc1aM/kZQGxZF/0oanQY9zTfen8b6VEs5GmSAhISq8uigMKWrpAg+vlRDWl2ImQmn6Z/v
 aqRGCG/E=
X-Gm-Gg: AZFdTZfl4thoMrQhhZ4k9NnzJAosS/u6urCvlGQ17IksfWzMDik1ndu/NmUuqjVWje6
 vcVShNi4n2C60loKwjiS64zxUgjs/eRHQjbmrAJIkqbdhLQ0trlGBC4xuewGx99MZTpNpw8RLMe
 o576F8gbEAd3lrF4vHcXJXcLpZTjR564yl40HDvwMkSHVHI2QqUXVEcok+wBNXTjr7OiUraWPGG
 m7OM8YYxjdIZZ+0VRZJcx0EssM8WwiHKUGK6SkX98FJG63fQ+NBLBQNjOXShceG26ZhIdHHCj3p
 sKApaKKHT0ezdcxgen0OpGtqndaeaXcT5xs7+3PuFbEot/Xl7cEBXOasjKTgEw2Q5RukfoXBUdE
 AbeEWOkCVMGTWINgHi6ehtuWJ8bY4TpLCpEvvN7Z8OfZKDICcvjtO2TYkiwbKxivd+xxOnSSD/q
 wDgbaaSpx02udyQzYy/FAzTu5bto3Zh3b7VPg/aVc3zzT2pz03+hzV2+CJB1N/hTCQDVZsbk9dO
 kwS3pRYnJzSY0HqZx48Q9mbPCOk9tK+k4T1VU37a4SScybvrAwmR8mOrNdZ1zjGeqFPQrgys9j1
 U+14YYQ1LevAwibMxuEbw0MEO3ZDZCnOZHyl8lwaNMF/gIi3gKpy4nA=
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id
 5a478bee46e88-38b27877a58mr48799308eec.25.1798882656883; 
 Sat, 02 Jan 2027 01:37:36 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:36 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 41/88] accel/tcg: Pass xlat_offset to notdirty_write
Date: Sat,  2 Jan 2027 20:32:12 +1100
Message-ID: <20270102093259.2313570-42-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1236.google.com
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

The proper data is had from TLBLookupOutput, and
will shortly not be available from CPUTLBEntryFull.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 12c6722e68..52add5e914 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1176,9 +1176,9 @@ static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
 }
 
 static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
-                           CPUTLBEntryFull *full, uintptr_t retaddr)
+                           hwaddr xlat_offset, uintptr_t retaddr)
 {
-    ram_addr_t ram_addr = mem_vaddr + full->xlat_offset;
+    ram_addr_t ram_addr = mem_vaddr + xlat_offset;
 
     trace_memory_notdirty_write_access(mem_vaddr, ram_addr, size);
 
@@ -1238,7 +1238,7 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
     /* Handle clean RAM pages.  */
     if (unlikely(flags & cleanup_flags & TLB_NOTDIRTY)) {
         int dirtysize = fault_size == 0 ? 1 : fault_size;
-        notdirty_write(cpu, addr, dirtysize, o.full, retaddr);
+        notdirty_write(cpu, addr, dirtysize, o.xlat_offset, retaddr);
         flags &= ~TLB_NOTDIRTY;
     }
 
@@ -1468,7 +1468,7 @@ static void mmu_watch_or_dirty(CPUState *cpu, MMULookupPageData *data,
 
     /* Note that notdirty is only set for writes. */
     if (flags & TLB_NOTDIRTY) {
-        notdirty_write(cpu, data->addr, data->size, data->o.full, ra);
+        notdirty_write(cpu, data->addr, data->size, data->o.xlat_offset, ra);
         flags &= ~TLB_NOTDIRTY;
     }
     data->o.flags = flags;
@@ -1607,7 +1607,7 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     }
 
     if (unlikely(flags & TLB_NOTDIRTY)) {
-        notdirty_write(cpu, addr, i.size, o.full, i.ra);
+        notdirty_write(cpu, addr, i.size, o.xlat_offset, i.ra);
     }
 
     wp_flags = cpu_watchpoint_address_matches(cpu, addr, i.size);
-- 
2.53.0


