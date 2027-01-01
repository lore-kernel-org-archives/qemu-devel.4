Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2132B606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW/kmD4K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjkiS-0005wd-NM; Fri, 01 Jan 2027 17:03:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xjkiO-0005vz-Ry
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 17:03:14 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xjkiM-0001UC-Vk
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 17:03:12 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B538660018;
 Fri,  1 Jan 2027 22:03:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0DCF1F000C4;
 Fri,  1 Jan 2027 22:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798840988;
 bh=xZg8YW3QzfOWB1i8d4f/4352J8LhtbbkbzwHo1LN1Us=;
 h=From:To:Cc:Subject:Date;
 b=fW/kmD4KenD8beSpqXZ4hlbrIQqfvYFTog4PFZXu/f8RUX2U5sGUD1BR0mPCpkDco
 sqrnACppx6+mLc30lM0kllT6hXbJ6scE3hTOpUNveHieDvJJCMfwff/Kl3iXGJwqgt
 D4kyU0k5ss1OjLz5WOy1NAh3Jg4ryprp5dGtd97/NAtqT0zbmWlwOZPmZqFgRb+A2F
 LnWfR6Ku56ruGnLFxlIDo3zsheG+v5YVHiUNPUHhIXT6n0HTU79niHMrlatihPv6vD
 vxRiK12T5cT+s+G4ARIrzpLUlJJgFDfzeQDkJ8/d9DW/mXyCI+iBVvJwNLUkYz8Qw2
 kFUfEmUpZO9vA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH] linux-user: Fix target msqid64_ds for 32-bit big endian
 architectures
Date: Fri,  1 Jan 2027 23:02:27 +0100
Message-ID: <20270101220252.317413-2-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The comment for the msqid64_ds struct in the kernel states that:
"On big-endian systems, the lower half [of the 64-bit time entries] is
in the wrong place."

This is wrong for some big-endian architectures which have an own copy of this
struct and store the 64-bit value at the correct place in high/low layout.

This patch fixes qemu to cope with this anomalie, e.g. for m68k.

Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c               | 63 ++++++++++++++++++++----------
 linux-user/x86_64/target_syscall.h | 14 -------
 2 files changed, 43 insertions(+), 34 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index aba54fb467..166bac602a 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4264,20 +4264,33 @@ static inline abi_long do_semtimedop(int semid,
 }
 #endif
 
-/*
- * On a 32-bit target the kernel's msqid64_ds stores each timestamp as
- * a pair of unsigned longs, so it is aligned like abi_ulong, not like
- * abi_ullong.
- */
-typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGNMENT)));
-#define target_swap_time64(x)   tswap64(x)
-
-struct target_msqid_ds
+struct target_msqid64_ds
 {
     struct target_ipc_perm msg_perm;
-    target_time64_t msg_stime;
-    target_time64_t msg_rtime;
-    target_time64_t msg_ctime;
+#if (TARGET_ABI_BITS == 64) || defined(TARGET_X86_64) || \
+    (defined(TARGET_MIPS) && defined(TARGET_ABI_MIPSN32))
+    #define MSG_TIME_64BITS
+    uint64_t msg_stime;
+    uint64_t msg_rtime;
+    uint64_t msg_ctime;
+#elif (defined(TARGET_MIPS)   && defined(TARGET_BIG_ENDIAN)) || \
+      (defined(TARGET_XTENSA) && defined(TARGET_BIG_ENDIAN)) || \
+      defined(TARGET_SPARC)   || defined(TARGET_HPPA)        || \
+      defined(TARGET_PPC)
+    abi_ulong msg_stime_high;
+    abi_ulong msg_stime;
+    abi_ulong msg_rtime_high;
+    abi_ulong msg_rtime;
+    abi_ulong msg_ctime_high;
+    abi_ulong msg_ctime;
+#else
+    abi_ulong msg_stime;
+    abi_ulong msg_stime_high;
+    abi_ulong msg_rtime;
+    abi_ulong msg_rtime_high;
+    abi_ulong msg_ctime;
+    abi_ulong msg_ctime_high;
+#endif
     abi_ulong __msg_cbytes;
     abi_ulong msg_qnum;
     abi_ulong msg_qbytes;
@@ -4290,15 +4303,20 @@ struct target_msqid_ds
 static inline abi_long target_to_host_msqid_ds(struct msqid_ds *host_md,
                                                abi_ulong target_addr)
 {
-    struct target_msqid_ds *target_md;
+    struct target_msqid64_ds *target_md;
 
     if (!lock_user_struct(VERIFY_READ, target_md, target_addr, 1))
         return -TARGET_EFAULT;
     if (target_to_host_ipc_perm(&(host_md->msg_perm),target_addr))
         return -TARGET_EFAULT;
-    host_md->msg_stime = target_swap_time64(target_md->msg_stime);
-    host_md->msg_rtime = target_swap_time64(target_md->msg_rtime);
-    host_md->msg_ctime = target_swap_time64(target_md->msg_ctime);
+    __get_user(host_md->msg_stime, &target_md->msg_stime);
+    __get_user(host_md->msg_rtime, &target_md->msg_rtime);
+    __get_user(host_md->msg_ctime, &target_md->msg_ctime);
+#if !defined(MSG_TIME_64BITS)
+    host_md->msg_stime |= ((uint64_t) tswapal(target_md->msg_stime_high)) << 32;
+    host_md->msg_rtime |= ((uint64_t) tswapal(target_md->msg_rtime_high)) << 32;
+    host_md->msg_ctime |= ((uint64_t) tswapal(target_md->msg_ctime_high)) << 32;
+#endif
     host_md->__msg_cbytes = tswapal(target_md->__msg_cbytes);
     host_md->msg_qnum = tswapal(target_md->msg_qnum);
     host_md->msg_qbytes = tswapal(target_md->msg_qbytes);
@@ -4311,15 +4329,20 @@ static inline abi_long target_to_host_msqid_ds(struct msqid_ds *host_md,
 static inline abi_long host_to_target_msqid_ds(abi_ulong target_addr,
                                                struct msqid_ds *host_md)
 {
-    struct target_msqid_ds *target_md;
+    struct target_msqid64_ds *target_md;
 
     if (!lock_user_struct(VERIFY_WRITE, target_md, target_addr, 0))
         return -TARGET_EFAULT;
     if (host_to_target_ipc_perm(target_addr,&(host_md->msg_perm)))
         return -TARGET_EFAULT;
-    target_md->msg_stime = target_swap_time64(host_md->msg_stime);
-    target_md->msg_rtime = target_swap_time64(host_md->msg_rtime);
-    target_md->msg_ctime = target_swap_time64(host_md->msg_ctime);
+    __put_user(host_md->msg_stime, &target_md->msg_stime);
+    __put_user(host_md->msg_rtime, &target_md->msg_rtime);
+    __put_user(host_md->msg_ctime, &target_md->msg_ctime);
+#if !defined(MSG_TIME_64BITS)
+    __put_user(host_md->msg_stime >> 32, &target_md->msg_stime_high);
+    __put_user(host_md->msg_rtime >> 32, &target_md->msg_rtime_high);
+    __put_user(host_md->msg_ctime >> 32, &target_md->msg_ctime_high);
+#endif
     target_md->__msg_cbytes = tswapal(host_md->__msg_cbytes);
     target_md->msg_qnum = tswapal(host_md->msg_qnum);
     target_md->msg_qbytes = tswapal(host_md->msg_qbytes);
diff --git a/linux-user/x86_64/target_syscall.h b/linux-user/x86_64/target_syscall.h
index 06f3af5c31..175dc1d732 100644
--- a/linux-user/x86_64/target_syscall.h
+++ b/linux-user/x86_64/target_syscall.h
@@ -51,20 +51,6 @@ struct target_ipc64_perm
 	abi_ulong		__unused2;
 };
 
-struct target_msqid64_ds {
-	struct target_ipc64_perm msg_perm;
-	unsigned int msg_stime;	/* last msgsnd time */
-	unsigned int msg_rtime;	/* last msgrcv time */
-	unsigned int msg_ctime;	/* last change time */
-	abi_ulong  msg_cbytes;	/* current number of bytes on queue */
-	abi_ulong  msg_qnum;	/* number of messages in queue */
-	abi_ulong  msg_qbytes;	/* max number of bytes on queue */
-	unsigned int msg_lspid;	/* pid of last msgsnd */
-	unsigned int msg_lrpid;	/* last receive pid */
-	abi_ulong  __unused4;
-	abi_ulong  __unused5;
-};
-
 #define UNAME_MACHINE "x86_64"
 #define UNAME_MINIMUM_RELEASE "2.6.32"
 
-- 
2.98.0


