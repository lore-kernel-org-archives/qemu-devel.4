Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D641606A685
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=eWO0fIA4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj2d-0004wT-Ap; Fri, 01 Jan 2027 15:15:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <79fccda17205eeef8e2c8a1ec0af46ade7588971@kylie.crudebyte.com>)
 id 1xjj2X-0004v0-Av; Fri, 01 Jan 2027 15:15:55 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <79fccda17205eeef8e2c8a1ec0af46ade7588971@kylie.crudebyte.com>)
 id 1xjj2U-0004cv-Uo; Fri, 01 Jan 2027 15:15:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=u9mL9q4Sz2Jc7JwdvhU+KCITCjQ+iC+JbuZp2DgSaD8=; b=eWO0f
 IA4mMz4eIhMK87MUXPip0wl7DMSLL3vceEvlIdrQgly3dYMHmgs/bLIT+6l3Vt+Nf2vTqXoU4gYy1
 Z54CDqFuUwGGxPNvP67JqX04d/7xwx8hC008nBdBpgJ85flsoLlSgWItrgrvnm6MX48ZzzsWJmVwN
 zljZFIxMrGO4/Ii6icMgJyJVLQ2nBQwm6Ml2aa0SpfAt0lv8gKWDKNR7Lp73wntmDHijZmWeoa0Or
 lbaRHfHRXGCs3IDg3Upa2QypLHrZEqcBnMOgOZknFLHEGnKhjyHTmqfh1PESP5iCwOFgZAhyETzt4
 btFtMGliW83JZPlG7uw+oYSnQr51skwjP1sFeHiLrn7GjgJJgC4bNvHdvxAuxDMoevd5pwuc6DKFa
 xcJqtJ2vrWmwTthusNDlvNBXRiztqbcfEDIADpt8jx9bRiAw0xUVz0jjWGc5Rdw776qVQuJjsWlEQ
 iYu+v26Zal7I4Sxu0OA1kL3qZU1m6wMX/40W6WJ4gTE21xmL89ypL/9BK3Gv296vEumBLaGiGt0Kd
 5HVSadsxrIyoBYZNlp1AEk1d+mY9/6x3nulXT7ZTFSfyMWf0rHRRb7eeae2FBls3cS36YWa4Ohr2o
 AU5vTlsgKXhGeAnB7O6+lZSYJJkyPyNPMYVtxhoFu9xgtruwFqYLUJlwsdkr10=;
Message-ID: <79fccda17205eeef8e2c8a1ec0af46ade7588971.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:50:39 +0100
Subject: [PATCH v4 01/13] hw/9pfs: make FID type assignment atomic across
 yields
To: qemu-devel@nongnu.org,
    qemu-stable@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=79fccda17205eeef8e2c8a1ec0af46ade7588971@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Request types that assign a semantic type to an untyped FID, currently:

  (Request Type) -> (Handler Function)
  ==================================
  - Topen/Tlopen -> v9fs_open()
  - Tlcreate     -> v9fs_lcreate()
  - Tcreate      -> v9fs_create()
  - Txattrwalk   -> v9fs_xattrwalk()

already verify that the FID is untyped (fid_type == P9_FID_NONE) at the
beginning of their handler, and eventually assign fidp->fid_type once the
asynchronous fs driver operation(s) succeeded.

However, as this overall operation spans several thread hops between check
and type assignment (without re-checking the type), a concurrent request
that intends to change the type (of the same FID) may cause a race
condition (TOCTOU), eventually allowing a guest-controlled (union
V9fsFidOpenState) type confusion.

Fix this by introducing an intermediate FID type state P9_FID_PENDING,
which is assigned early on main thread to temporarily mark the FID as
"in transition" to its final, real FID type. This prevents other requests
from concurrently changing the FID type while OTOH distinguishing it
from a real FID type, which in turn prevents access to undefined union
payload.

Once the overall FID type operation completed successfully on the request
handler, which may involve several fs driver operations on background
worker threads, the FID is then assigned its final, real FID type, which
eventually unlocks access to the FID type dependent union payload by other
requests.

This changes the FID state machine from:

  P9_FID_NONE (start) ---> ( P9_FID_FILE |
                             P9_FID_DIR  |
                             P9_FID_XATTR )

to now:

  P9_FID_NONE (start) ---> P9_FID_PENDING ---> ( P9_FID_FILE |
       ^                        |                P9_FID_DIR  |
       |                        |                P9_FID_XATTR )
       |                        |
       +------------------------+

The fallback from "pending" to "none" happens if an error occurs during
the overall FID type assignment operation.

Like before though, there is still no return to "none" once a real FID
type had been assigned, because the 9p protocol only allows to Tclunk a
FID which destroys the FID (end of life).

Fixes: d62dbb51f76d ("virtio-9p: Add fidtype so that we can do type specific operation")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4664
Reported-by: Ken Hsu <https://gitlab.com/96baws69>
Reported-by: Rick de Jager <https://gitlab.com/rick219>
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 hw/9pfs/9p.c | 73 +++++++++++++++++++++++++++++++++++++++++++++++++---
 hw/9pfs/9p.h | 21 +++++++++++++++
 2 files changed, 91 insertions(+), 3 deletions(-)

diff --git a/hw/9pfs/9p.c b/hw/9pfs/9p.c
index 730d1279bb..e03eb61466 100644
--- a/hw/9pfs/9p.c
+++ b/hw/9pfs/9p.c
@@ -672,6 +672,47 @@ static void coroutine_fn virtfs_reset(V9fsPDU *pdu)
     s->ctx.xattr_fid_count = 0;
 }
 
+/*
+ * Claim a FID type change for a yet untyped FID.
+ *
+ * This function must be called on main thread only. It sets the FID type as
+ * "pending", to prevent further concurrent mutations of the FID type dependent
+ * union payload, until that union payload was fully defined by the request
+ * handler, which may span several thread hops.
+ *
+ * Returns true if the FID type change was claimed successfully, false if a
+ * FID type change has already been claimed or a real FID type assigned.
+ *
+ * Since "pending" is just a transitional state: If the claim succeeded, the
+ * request must then eventually either change to the real FID type once the
+ * overall operation completed successfully, or call v9fs_fid_type_unclaim()
+ * if the overall FID type assignment operation failed for some reason.
+ *
+ * If the claim failed, the request must not call v9fs_fid_type_unclaim(), as
+ * the "pending" state then belongs to a different, concurrent request.
+ */
+static bool v9fs_fid_type_claim(V9fsFidState *fidp)
+{
+    if (fidp->fid_type != P9_FID_NONE) {
+        return false;
+    }
+    fidp->fid_type = P9_FID_PENDING;
+    return true;
+}
+
+/*
+ * Drop the previously claimed FID type change. This must be called by the
+ * request handler on error case, i.e. if it failed to assign the final real
+ * FID type.
+ */
+static void v9fs_fid_type_unclaim(V9fsFidState *fidp)
+{
+    /* intentionally inert on real FID types: simplifies error-case handling */
+    if (fidp->fid_type == P9_FID_PENDING) {
+        fidp->fid_type = P9_FID_NONE;
+    }
+}
+
 #define P9_QID_TYPE_DIR         0x80
 #define P9_QID_TYPE_SYMLINK     0x02
 
@@ -2129,6 +2170,7 @@ static void coroutine_fn v9fs_open(void *opaque)
     V9fsPDU *pdu = opaque;
     V9fsState *s = pdu->s;
     g_autofree char *trace_oflags = NULL;
+    bool claimed = false;
 
     if (s->proto_version == V9FS_PROTO_2000L) {
         err = pdu_unmarshal(pdu, offset, "dd", &fid, &mode);
@@ -2153,7 +2195,8 @@ static void coroutine_fn v9fs_open(void *opaque)
         err = -ENOENT;
         goto out_nofid;
     }
-    if (fidp->fid_type != P9_FID_NONE) {
+    claimed = v9fs_fid_type_claim(fidp);
+    if (!claimed) {
         err = -EINVAL;
         goto out;
     }
@@ -2213,6 +2256,9 @@ static void coroutine_fn v9fs_open(void *opaque)
     trace_v9fs_open_return(pdu->tag, pdu->id,
                            qid.type, qid.version, qid.path, iounit);
 out:
+    if (claimed) {
+        v9fs_fid_type_unclaim(fidp);
+    }
     put_fid(pdu, fidp);
 out_nofid:
     pdu_complete(pdu, err);
@@ -2230,6 +2276,7 @@ static void coroutine_fn v9fs_lcreate(void *opaque)
     V9fsQID qid;
     int32_t iounit;
     V9fsPDU *pdu = opaque;
+    bool claimed = false;
 
     v9fs_string_init(&name);
     err = pdu_unmarshal(pdu, offset, "dsddd", &dfid,
@@ -2249,7 +2296,8 @@ static void coroutine_fn v9fs_lcreate(void *opaque)
         err = -ENOENT;
         goto out_nofid;
     }
-    if (fidp->fid_type != P9_FID_NONE) {
+    claimed = v9fs_fid_type_claim(fidp);
+    if (!claimed) {
         err = -EINVAL;
         goto out;
     }
@@ -2282,6 +2330,9 @@ static void coroutine_fn v9fs_lcreate(void *opaque)
     trace_v9fs_lcreate_return(pdu->tag, pdu->id,
                               qid.type, qid.version, qid.path, iounit);
 out:
+    if (claimed) {
+        v9fs_fid_type_unclaim(fidp);
+    }
     put_fid(pdu, fidp);
 out_nofid:
     pdu_complete(pdu, err);
@@ -2944,6 +2995,7 @@ static void coroutine_fn v9fs_create(void *opaque)
     int iounit;
     V9fsPDU *pdu = opaque;
     V9fsState *s = pdu->s;
+    bool claimed = false;
 
     v9fs_path_init(&path);
     v9fs_string_init(&name);
@@ -2965,7 +3017,8 @@ static void coroutine_fn v9fs_create(void *opaque)
         err = -EINVAL;
         goto out_nofid;
     }
-    if (fidp->fid_type != P9_FID_NONE) {
+    claimed = v9fs_fid_type_claim(fidp);
+    if (!claimed) {
         err = -EINVAL;
         goto out;
     }
@@ -3115,6 +3168,9 @@ static void coroutine_fn v9fs_create(void *opaque)
     trace_v9fs_create_return(pdu->tag, pdu->id,
                              qid.type, qid.version, qid.path, iounit);
 out:
+    if (claimed) {
+        v9fs_fid_type_unclaim(fidp);
+    }
     put_fid(pdu, fidp);
 out_nofid:
    pdu_complete(pdu, err);
@@ -4057,6 +4113,7 @@ static void coroutine_fn v9fs_xattrwalk(void *opaque)
     V9fsFidState *xattr_fidp = NULL;
     V9fsPDU *pdu = opaque;
     V9fsState *s = pdu->s;
+    bool claimed = false;
 
     v9fs_string_init(&name);
     err = pdu_unmarshal(pdu, offset, "dds", &fid, &newfid, &name);
@@ -4075,6 +4132,13 @@ static void coroutine_fn v9fs_xattrwalk(void *opaque)
         err = -EINVAL;
         goto out;
     }
+    /*
+     * This freshly allocated FID is visible to other requests from now on, but
+     * gets its final real type assigned below only after fs background worker
+     * yields. So claim a FID type change right away (nobody else could have
+     * claimed a FID type change at this point yet, so result can be ignored).
+     */
+    claimed = v9fs_fid_type_claim(xattr_fidp);
     v9fs_path_copy(&xattr_fidp->path, &file_fidp->path);
     if (!v9fs_string_size(&name)) {
         /*
@@ -4163,6 +4227,9 @@ static void coroutine_fn v9fs_xattrwalk(void *opaque)
 out:
     put_fid(pdu, file_fidp);
     if (xattr_fidp) {
+        if (claimed) {
+            v9fs_fid_type_unclaim(xattr_fidp);
+        }
         put_fid(pdu, xattr_fidp);
     }
 out_nofid:
diff --git a/hw/9pfs/9p.h b/hw/9pfs/9p.h
index df01d99bad..2cac827089 100644
--- a/hw/9pfs/9p.h
+++ b/hw/9pfs/9p.h
@@ -171,6 +171,27 @@ enum {
     P9_FID_FILE,
     P9_FID_DIR,
     P9_FID_XATTR,
+    /*
+     * In transition from "none" to one of the actual FID types above:
+     *
+     * The data semantic (union V9fsFidOpenState access) of a FID object
+     * depends on the FID type. A FID type assignment operation spans from main
+     * thread to fs worker thread(s). This intermediate "pending" state
+     * makes this thread-spanning operation atomic, solving the following
+     * concurrency dilemma:
+     *
+     * - Setting the real FID type early on main thread would allow concurrent
+     *   requests to access yet undefined union payload.
+     *
+     * - Setting the real type late OTOH (directly from "none") after fs worker
+     *   thread(s) completed, would allow concurrent requests to override an
+     *   already (partially or fully) defined union payload.
+     *
+     * Instead, a FID type is therefore first set from "none" -> "pending" on
+     * main thread, and then set from "pending" -> real FID type after required
+     * fs worker thread(s) completed.
+     */
+    P9_FID_PENDING,
 };
 
 typedef struct V9fsConf
-- 
2.47.3


