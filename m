Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63070606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZJBY1ZVu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUV-0002Xv-O6; Sat, 02 Jan 2027 04:33:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUT-0002XE-Uc
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:34 -0500
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUS-0002PU-19
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:33 -0500
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so6759436c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882410; x=1799487210;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YltiEOz16HZuPJsZTrG+mmVw1F4IAb863OLhe+4cLP0=;
 b=ZJBY1ZVu6Pi/050Vm9iEH0n3zSmLgK61kzRqqco8vgtu0FbPL1KB+bMijegI4fZY17
 b/1/7wk8gTOE50MBtUi9XoT7BqiiZxG7+KsvzLKD58p/yR0i+6v7fPi3h5kOfnsjAUAa
 1A6AzX7hd3OZ5qgMFD2l7OEFOBSCm0SIazk2Nz0MuJHa5L8y6iKnyUFbqqacWa3RjCiD
 hTnxUc9U6Jwn1GUrOJQpiFarI4t6yyDVkfvvgnkz/dIikUsO3xQsqfMVHkUBVwd9caf4
 ZVrRFGrl47XQtR3mEqs6MndrY2E4EFspugZIQwSPMKuhiHW1GX2OrB5NVzURnutYxhTq
 AaRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882410; x=1799487210;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YltiEOz16HZuPJsZTrG+mmVw1F4IAb863OLhe+4cLP0=;
 b=phKWdR9SPo3BTfPX0LplNqJugQdsmCpLoQvR+k2WUAE3DPumPQaJUsqIGl4GKLjFk4
 WSmOujMadRgz6vc8Bd2TnUttR4LxhthOV0Qz9I2uJopmMeoMbgZKVydSupHa7aVqibZ/
 CIWPfyBmbEL1xzEfwMAtRD299snjzA4WQDmB5gtubCEp8+ws5fJ58RXHJum02g2dWCo7
 xHrRftx09rwTev36NPavvF1Lz+FvYEXYGzKcJROvhP/GBwaY3u9MWFTnLhfo1nasqQ7h
 f+IZvayj+ePQK19TbL/ZCJDFSu2czoDPBxGKEDR0CsbxuQt/9CGyCIXOlyoGaF2CHyY8
 2kNQ==
X-Gm-Message-State: AB4q+uHRcFdVY/bdMz9Yj+09sk3/4rMMpqxxEgd796Z9hMtLHLOTXR10
 ov1YV3iL/o4JkmaB/fZ9mAY9AqbiWFe+IsMrH1fFhE/ZLQMgvqpNkUrj/tv1fKoeGWNLQRTbeFc
 jCjaU/3E=
X-Gm-Gg: AZFdTZfOzhWK0VGf6XvWLA9suZRfsfnCOUfDa02IdsQDTECW/CJCmuhd9Qqtl2L+nMT
 30WxvLpUqUaL+MROsrYU9/flQKt9iBVRThoUbkxsyf37oHH1Hkm3DtoVV50O+uO+VHVQ36xXb2m
 xjrdHnCm9zSN20lG1i433mhLAQXH1+sm8HFazBJbyTsdA2uq9Ka6N/jcNFYpr6nTvrvPxwGLnr1
 2g/MUOpL+I6Xwv/J0CJvOSQnyPattAKspc0oFzb3TS3BFS92MDkpwkATF1U6sMO1CtqvxXNaxvE
 rZfKB55hdNhcvbTYQlVFIDB4LZ8KJFNBw/nKdwXqGqWMYGu4Id3F6bGkrxk3NxS7Ofq/SficlU2
 01PGfIe4Gqyl88SMklOsF0gx+j557m8iGJxByVz3OkDYIW1uEhlwnAfagFeRSsCdzw651SJJAFB
 ZYVWPAA26JGdkc/xdL7/ady1PHTQGdJAFeitDCf3ZNB7dXZ41BE1gi4z6ZdfkeY6BZskv4IsgcD
 hQQk9E6da7V3MY2/np6MNXDggINaJDKxBdp5urdONudzAwIcFzr5XtIlddfVI9vLsHvYLHRui97
 r5/T+KNN/ILj5m/E2tt8NXtDcRN1rmtkNdqsejOLvRwXUVIpXxRTfrc=
X-Received: by 2002:a05:7022:b149:20b0:1c8:99ea:9d02 with SMTP id
 a92af1059eb24-1c9b76f8f9fmr32663492c88.10.1798882409749; 
 Sat, 02 Jan 2027 01:33:29 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:29 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 11/88] system/memory: Export flatview_lookup to
 memory-internal.h
Date: Sat,  2 Jan 2027 20:31:42 +1100
Message-ID: <20270102093259.2313570-12-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1232;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1232.google.com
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
 system/memory-internal.h | 23 +++++++++++++++++++++++
 system/memory.c          | 25 +------------------------
 2 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/system/memory-internal.h b/system/memory-internal.h
index b2b9b5b0c5..015dd4666d 100644
--- a/system/memory-internal.h
+++ b/system/memory-internal.h
@@ -14,6 +14,27 @@
 #ifndef MEMORY_INTERNAL_H
 #define MEMORY_INTERNAL_H
 
+/*
+ * Note that signed integers are needed for negative offsetting in aliases
+ * (large MemoryRegion::alias_offset).
+ */
+typedef struct AddrRange {
+    Int128 start;
+    Int128 size;
+} AddrRange;
+
+/* Range of memory in the global map.  Addresses are absolute. */
+struct FlatRange {
+    MemoryRegion *mr;
+    hwaddr offset_in_region;
+    AddrRange addr;
+    uint8_t dirty_log_mask;
+    bool romd_mode;
+    bool readonly;
+    bool nonvolatile;
+    bool unmergeable;
+};
+
 void machine_memory_init(void);
 
 static inline AddressSpaceDispatch *flatview_to_dispatch(FlatView *fv)
@@ -37,6 +58,8 @@ AddressSpaceDispatch *address_space_dispatch_new(FlatView *fv);
 void address_space_dispatch_compact(AddressSpaceDispatch *d);
 void address_space_dispatch_free(AddressSpaceDispatch *d);
 
+FlatRange *flatview_lookup(FlatView *view, AddrRange addr);
+
 void mtree_print_dispatch(struct AddressSpaceDispatch *d,
                           MemoryRegion *root);
 
diff --git a/system/memory.c b/system/memory.c
index 56c5dd6c8a..884c0e3449 100644
--- a/system/memory.c
+++ b/system/memory.c
@@ -54,17 +54,6 @@ static QTAILQ_HEAD(, AddressSpace) address_spaces
 
 static GHashTable *flat_views;
 
-typedef struct AddrRange AddrRange;
-
-/*
- * Note that signed integers are needed for negative offsetting in aliases
- * (large MemoryRegion::alias_offset).
- */
-struct AddrRange {
-    Int128 start;
-    Int128 size;
-};
-
 static AddrRange addrrange_make(Int128 start, Int128 size)
 {
     return (AddrRange) { start, size };
@@ -219,18 +208,6 @@ static bool memory_region_ioeventfd_equal(MemoryRegionIoeventfd *a,
     return false;
 }
 
-/* Range of memory in the global map.  Addresses are absolute. */
-struct FlatRange {
-    MemoryRegion *mr;
-    hwaddr offset_in_region;
-    AddrRange addr;
-    uint8_t dirty_log_mask;
-    bool romd_mode;
-    bool readonly;
-    bool nonvolatile;
-    bool unmergeable;
-};
-
 #define FOR_EACH_FLAT_RANGE(var, view)          \
     for (var = (view)->ranges; var < (view)->ranges + (view)->nr; ++var)
 
@@ -2661,7 +2638,7 @@ static int cmp_flatrange_addr(const void *addr_, const void *fr_)
     return 0;
 }
 
-static FlatRange *flatview_lookup(FlatView *view, AddrRange addr)
+FlatRange *flatview_lookup(FlatView *view, AddrRange addr)
 {
     return bsearch(&addr, view->ranges, view->nr,
                    sizeof(FlatRange), cmp_flatrange_addr);
-- 
2.53.0


