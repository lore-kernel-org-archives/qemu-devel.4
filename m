Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4819606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 18:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqQs5Ucc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjgzu-0004PL-4x; Fri, 01 Jan 2027 13:05:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xjgzQ-0004Mb-Ml; Fri, 01 Jan 2027 13:04:35 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xjgzO-0005se-9J; Fri, 01 Jan 2027 13:04:32 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33B6960104;
 Fri,  1 Jan 2027 18:04:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C611F000CA;
 Fri,  1 Jan 2027 18:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798826667;
 bh=SHa7+wwlwLTgmqWGi6pDwwYUP3I1Q4Z1RouwbfK7VcM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kqQs5UccaWWOTx7NYpP/cldIcv6LlPNgh1aju7hdD/suk1leXKWjHf+nFlpjDtU8Q
 1L9dyObejX3lGnSc9VZwTnFXDfXuq1igvvwXufwvZHawOx6JpOc1iCaQ7wZXcskMQg
 PTj+eouCOC6izJtCBSN3zyHEfvuxb/kEeiC500Ie0NbXqNOe6NPCKxf+AJeXfU0nNg
 dHZNuz12SUFp61QpCguKXkFwNjCWzpMPC5xk+25+zbJabKxp0Yt+msz8J9qtqjMzpC
 2sVEsnAm0JGtVTQEju8jH45+T5Ibvm8k/WwvGVQOPWKJoldS2kyENlMBIK/WgSTAx9
 /nH5skZK9PnYg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
	qemu-stable@nongnu.org
Subject: [PATCH 2/2] linux-user: Fix semctl() on hppa and sparc
Date: Fri,  1 Jan 2027 19:03:37 +0100
Message-ID: <20270101180401.208006-3-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101180401.208006-2-deller@kernel.org>
References: <20270101180401.208006-2-deller@kernel.org>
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

Add the missing target_ipc64_perm and target_semid64_ds structs for hppa
and sparc and modify target_to_host_ipc_perm() and host_to_target_ipc_perm()
to handle the target_ipc64_perm struct on those platforms.  The seq and
key struct members can have different bit widths than the host, so use
__get_user() and __put_user() instead of tswap32().
Finally, allow to run the test program on hppa and sparc.

Cc: qemu-stable@nongnu.org
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/hppa/target_structs.h           | 26 ++++++++++++++++++++
 linux-user/sparc/target_structs.h          | 26 ++++++++++++++++++++
 linux-user/syscall.c                       | 28 +++++++++++++++++-----
 tests/tcg/multiarch/linux/linux-sem-time.c | 10 --------
 4 files changed, 74 insertions(+), 16 deletions(-)

diff --git a/linux-user/hppa/target_structs.h b/linux-user/hppa/target_structs.h
index b7cf4a3b0f..bec5ba2a8f 100644
--- a/linux-user/hppa/target_structs.h
+++ b/linux-user/hppa/target_structs.h
@@ -51,4 +51,30 @@ struct target_shmid_ds {
     abi_ulong __unused2;
 };
 
+#define TARGET_IPC64_PERM
+struct target_ipc64_perm
+{
+        abi_int        key;
+        abi_uint       uid;
+        abi_uint       gid;
+        abi_uint       cuid;
+        abi_uint       cgid;
+        abi_uint       mode;
+        abi_ushort     __pad2;
+        abi_ushort     seq;
+        abi_uint       __pad3;
+        uint64_t       __unused1;
+        uint64_t       __unused2;
+};
+
+#define TARGET_SEMID64_DS
+struct target_semid64_ds {
+        struct target_ipc64_perm sem_perm;
+        uint64_t        sem_otime;
+        uint64_t        sem_ctime;
+        abi_ulong       sem_nsems;
+        abi_ulong       __unused1;
+        abi_ulong       __unused2;
+};
+
 #endif
diff --git a/linux-user/sparc/target_structs.h b/linux-user/sparc/target_structs.h
index beeace8fb2..5b58f9268f 100644
--- a/linux-user/sparc/target_structs.h
+++ b/linux-user/sparc/target_structs.h
@@ -52,4 +52,30 @@ struct target_shmid_ds {
     abi_ulong __unused2;
 };
 
+#define TARGET_IPC64_PERM
+struct target_ipc64_perm
+{
+        abi_int        key;
+        abi_uint       uid;
+        abi_uint       gid;
+        abi_uint       cuid;
+        abi_uint       cgid;
+        abi_uint       mode;
+        abi_ushort     __pad2;
+        abi_ushort     seq;
+        abi_uint       __pad3;
+        uint64_t       __unused1;
+        uint64_t       __unused2;
+};
+
+#define TARGET_SEMID64_DS
+struct target_semid64_ds {
+        struct target_ipc64_perm sem_perm;
+        uint64_t        sem_otime;
+        uint64_t        sem_ctime;
+        abi_ulong       sem_nsems;
+        abi_ulong       __unused1;
+        abi_ulong       __unused2;
+};
+
 #endif
diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index a3206e4351..aba54fb467 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3902,19 +3902,27 @@ struct target_semid64_ds
 static inline abi_long target_to_host_ipc_perm(struct ipc_perm *host_ip,
                                                abi_ulong target_addr)
 {
-    struct target_ipc_perm *target_ip;
     struct target_semid64_ds *target_sd;
+    typeof(target_sd->sem_perm) *target_ip;
 
     if (!lock_user_struct(VERIFY_READ, target_sd, target_addr, 1))
         return -TARGET_EFAULT;
     target_ip = &(target_sd->sem_perm);
+#ifdef TARGET_IPC64_PERM
+    host_ip->__key = tswap32(target_ip->key);
+#else
     host_ip->__key = tswap32(target_ip->__key);
+#endif
     host_ip->uid = tswap32(target_ip->uid);
     host_ip->gid = tswap32(target_ip->gid);
     host_ip->cuid = tswap32(target_ip->cuid);
     host_ip->cgid = tswap32(target_ip->cgid);
     __get_user(host_ip->mode, &target_ip->mode);
+#ifdef TARGET_IPC64_PERM
+    __get_user(host_ip->__seq, &target_ip->seq);
+#else
     __get_user(host_ip->__seq, &target_ip->__seq);
+#endif
     unlock_user_struct(target_sd, target_addr, 0);
     return 0;
 }
@@ -3922,19 +3930,27 @@ static inline abi_long target_to_host_ipc_perm(struct ipc_perm *host_ip,
 static inline abi_long host_to_target_ipc_perm(abi_ulong target_addr,
                                                struct ipc_perm *host_ip)
 {
-    struct target_ipc_perm *target_ip;
     struct target_semid64_ds *target_sd;
+    typeof(target_sd->sem_perm) *target_ip;
 
     if (!lock_user_struct(VERIFY_WRITE, target_sd, target_addr, 0))
         return -TARGET_EFAULT;
     target_ip = &(target_sd->sem_perm);
+#ifdef TARGET_IPC64_PERM
+    target_ip->key = tswap32(host_ip->__key);
+#else
     target_ip->__key = tswap32(host_ip->__key);
+#endif
     target_ip->uid = tswap32(host_ip->uid);
     target_ip->gid = tswap32(host_ip->gid);
     target_ip->cuid = tswap32(host_ip->cuid);
     target_ip->cgid = tswap32(host_ip->cgid);
     __put_user(host_ip->mode, &target_ip->mode);
+#ifdef TARGET_IPC64_PERM
+    __put_user(host_ip->__seq, &target_ip->seq);
+#else
     __put_user(host_ip->__seq, &target_ip->__seq);
+#endif
     unlock_user_struct(target_sd, target_addr, 1);
     return 0;
 }
@@ -3949,8 +3965,8 @@ static inline abi_long target_to_host_semid_ds(struct semid_ds *host_sd,
     if (target_to_host_ipc_perm(&(host_sd->sem_perm),target_addr))
         return -TARGET_EFAULT;
     host_sd->sem_nsems = tswapal(target_sd->sem_nsems);
-    host_sd->sem_otime = tswapal(target_sd->sem_otime);
-    host_sd->sem_ctime = tswapal(target_sd->sem_ctime);
+    __get_user(host_sd->sem_otime, &target_sd->sem_otime);
+    __get_user(host_sd->sem_ctime, &target_sd->sem_ctime);
     unlock_user_struct(target_sd, target_addr, 0);
     return 0;
 }
@@ -3965,8 +3981,8 @@ static inline abi_long host_to_target_semid_ds(abi_ulong target_addr,
     if (host_to_target_ipc_perm(target_addr,&(host_sd->sem_perm)))
         return -TARGET_EFAULT;
     target_sd->sem_nsems = tswapal(host_sd->sem_nsems);
-    target_sd->sem_otime = tswapal(host_sd->sem_otime);
-    target_sd->sem_ctime = tswapal(host_sd->sem_ctime);
+    __put_user(host_sd->sem_otime, &target_sd->sem_otime);
+    __put_user(host_sd->sem_ctime, &target_sd->sem_ctime);
     unlock_user_struct(target_sd, target_addr, 1);
     return 0;
 }
diff --git a/tests/tcg/multiarch/linux/linux-sem-time.c b/tests/tcg/multiarch/linux/linux-sem-time.c
index 383c79817e..c92f6687ad 100644
--- a/tests/tcg/multiarch/linux/linux-sem-time.c
+++ b/tests/tcg/multiarch/linux/linux-sem-time.c
@@ -21,18 +21,8 @@ int main(void)
     struct semid_ds ds;
     union semun arg = { .buf = &ds };
     time_t before, after;
-    struct utsname u;
     int id;
 
-    /*
-     * hppa and 32-bit sparc put the high word of each time first, like
-     * 32-bit ppc, but QEMU does not handle them yet.
-     */
-    assert(uname(&u) == 0);
-    if (!strcmp(u.machine, "parisc") || !strcmp(u.machine, "sparc")) {
-        return 0;
-    }
-
     before = time(NULL);
     id = semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);
     assert(id != -1);
-- 
2.98.0


