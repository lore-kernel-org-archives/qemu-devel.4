Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74350606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DMuRshqb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUL-0002UN-Iw; Sat, 02 Jan 2027 04:33:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUE-0002SR-Ps
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:18 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUB-0000wS-Qe
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:17 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1c00498b978so5381151c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882394; x=1799487194;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yW8lmMyrZjFY4ilBskFnnwdyRVsJygRD//Fx9B7WaL8=;
 b=DMuRshqbLMGXqDVmnVbz1lK8XnGuUyqjhJYbUD80fndpEbJHGNTwYPhkwDIxkeIn+m
 hGyXnipIXVC9DlhnXJxO07kioV9xcSqxdnJ89B9JQlADRYUCYY1uVqJqKjTUbdCGiCKm
 pqOYc1Y/XnM43L1pC9SeMnM12JuqmydVG4imoSYzQkbl0C0UHeJwdmoaitXpSwZK5Vee
 4MdH8qlRhvdvhVS6zUsqEFotZplrMdKxCQ9y9gj5RN7NEC3FfIxXMKVroPeaqXQV8Hmj
 pTD2n3fHunkj4yaJ+/mcEOZD4iSusHGyRff+TseIs0J3+fW61/B1R0k6/RuN4uT152Fu
 dG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882394; x=1799487194;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yW8lmMyrZjFY4ilBskFnnwdyRVsJygRD//Fx9B7WaL8=;
 b=K3QJF5FPIHTg3pQUL6/TEvmB/Ck9L0fwMN1rarIGbr7ARyJn40fPse7kibaUPtp7Oc
 Zk2ZYBV3+XuSc5D8PkawYQwxFF/EOPPgkjC7MTvcNc0HFytuaWwmUZsP/p574VL75S2W
 WKTb7Vjt1VEbXxRjUjG3coQaxU0UofWZZWn1oNFR7H3tc4LrZxyHaSOngZ2G6/36uy5o
 sqShjIks/baeU5WYVb4Bjs3if3XYNNMTJtXcxYLj7JHjnSyZIaEW58pZurxkeGsB1nGu
 64myRatgOrLiLeojeEnCa7GX5NBfRJ3ORkk0W9BeXMYn+u6bd+8GXnbTiY27GilOog4L
 Ea+A==
X-Gm-Message-State: AB4q+uFrufT1bxPWLleED25G+Px+fjYulJoBMdVoeLRbCkV2f/nMfGWg
 nM/cJnUhBSp1IKHCzYWJkx/6uHBN2v/WIEsHxe9L6yYJXidKxPOHD2EsnhmVz7HIrLJKtwrnr7G
 ehPofm2k=
X-Gm-Gg: AZFdTZdRRcxRklr7hDoXofH9EjDYyOeLVd/nRr8G0qT9lbX+o7nrF7/isjz1oqJizlJ
 VhhqNLr/OXHeBuAAzNnAIHZcjgNzpFCBqOxPPSGgxfOxdXEBMQBJpUbV5VbHfSE8oM5dDFCIdtC
 e+uHcMYpG3Vyxszxmmm3odhWRE3vJHeWVMXcZy7sjpw7beGeDabIZVUp2gHAYvp5ywdCUfDHyZB
 RG9kNVBtU5cgtCOvbDoE5sio25P6Vy0nkFVnjnUGNdEDxn/wr0hXwQkzJQxddQrEFDnJzqcwObu
 3A55LMWf/ZHKZ8knE0HZCmz8jZIZuxY0rAhuaXaug2HIEl/XxJaSwal1GWNFy5zAnobojwhYDPm
 PQZRlB0DWDOiICJk4oaK0NoiXMRHazZkOuk4gxn/Dc+3hA/uc0tIA9Clta2LFMyHX873JbTlxVA
 H4cWkVN3exfh7QMIvhFBX4hwuSaII6Grtx7zPxoD3/IcKyEZp+HvBd3ienIZNuNigkjvmj3GUJz
 nvzMGsVKwKpDvL81O8rMJ1Xuf+iSubyhL+nceIpv9U9sdbWFaYUXIPGTUeN4Z+ilPJtHiIseCrm
 mVgREc7IlQ/eRImbhNJX9m0tCrdLtSRSYWuxphdylYBU0B+aD54ke83vdS2duXB9r+q5xZy8c93
 P
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id
 a92af1059eb24-1c9aff44dfdmr33199987c88.0.1798882394119; 
 Sat, 02 Jan 2027 01:33:14 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:13 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 04/88] util/interval-tree: Introduce
 interval_tree_free_nodes
Date: Sat,  2 Jan 2027 20:31:35 +1100
Message-ID: <20270102093259.2313570-5-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122b.google.com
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

Provide a general-purpose release-all-nodes operation, that allows
for the IntervalTreeNode to be embeded within a larger structure.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/qemu/interval-tree.h | 11 +++++++++++
 common-user/selfmap.c        | 13 +------------
 util/interval-tree.c         | 20 ++++++++++++++++++++
 3 files changed, 32 insertions(+), 12 deletions(-)

diff --git a/include/qemu/interval-tree.h b/include/qemu/interval-tree.h
index 25006debe8..d90ea6d17f 100644
--- a/include/qemu/interval-tree.h
+++ b/include/qemu/interval-tree.h
@@ -96,4 +96,15 @@ IntervalTreeNode *interval_tree_iter_first(IntervalTreeRoot *root,
 IntervalTreeNode *interval_tree_iter_next(IntervalTreeNode *node,
                                           uint64_t start, uint64_t last);
 
+/**
+ * interval_tree_free_nodes:
+ * @root: root of the tree
+ * @it_offset: offset from outermost type to IntervalTreeNode
+ *
+ * Free, via g_free, all nodes under @root.  IntervalTreeNode may
+ * not be the true type of the nodes allocated; @it_offset gives
+ * the offset from the outermost type to the IntervalTreeNode member.
+ */
+void interval_tree_free_nodes(IntervalTreeRoot *root, size_t it_offset);
+
 #endif /* QEMU_INTERVAL_TREE_H */
diff --git a/common-user/selfmap.c b/common-user/selfmap.c
index 139dae15e8..1c65f5880a 100644
--- a/common-user/selfmap.c
+++ b/common-user/selfmap.c
@@ -134,23 +134,12 @@ IntervalTreeRoot *read_self_maps(void)
  * @root: an interval tree
  *
  * Free a tree of MapInfo structures.
- * Since we allocated each MapInfo in one chunk, we need not consider the
- * contents and can simply free each RBNode.
  */
 
-static void free_rbnode(RBNode *n)
-{
-    if (n) {
-        free_rbnode(n->rb_left);
-        free_rbnode(n->rb_right);
-        g_free(n);
-    }
-}
-
 void free_self_maps(IntervalTreeRoot *root)
 {
     if (root) {
-        free_rbnode(root->rb_root.rb_node);
+        interval_tree_free_nodes(root, offsetof(MapInfo, itree));
         g_free(root);
     }
 }
diff --git a/util/interval-tree.c b/util/interval-tree.c
index 53465182e6..663d3ec222 100644
--- a/util/interval-tree.c
+++ b/util/interval-tree.c
@@ -639,6 +639,16 @@ static void rb_erase_augmented_cached(RBNode *node, RBRootLeftCached *root,
     rb_erase_augmented(node, &root->rb_root, augment);
 }
 
+static void rb_node_free(RBNode *rb, size_t rb_offset)
+{
+    if (rb->rb_left) {
+        rb_node_free(rb->rb_left, rb_offset);
+    }
+    if (rb->rb_right) {
+        rb_node_free(rb->rb_right, rb_offset);
+    }
+    g_free((void *)rb - rb_offset);
+}
 
 /*
  * Interval trees.
@@ -870,6 +880,16 @@ IntervalTreeNode *interval_tree_iter_next(IntervalTreeNode *node,
     }
 }
 
+void interval_tree_free_nodes(IntervalTreeRoot *root, size_t it_offset)
+{
+    if (root && root->rb_root.rb_node) {
+        rb_node_free(root->rb_root.rb_node,
+                     it_offset + offsetof(IntervalTreeNode, rb));
+        root->rb_root.rb_node = NULL;
+        root->rb_leftmost = NULL;
+    }
+}
+
 /* Occasionally useful for calling from within the debugger. */
 #if 0
 static void debug_interval_tree_int(IntervalTreeNode *node,
-- 
2.53.0


