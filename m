Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89095606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUhY84UJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtCz-0004PV-2B; Sat, 02 Jan 2027 02:07:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCb-00040z-F5
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCY-0000vP-Cf
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873612;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LQ11UCszcTVXv1osw2jt5MBf1uP38Cnvc1miUl0YnSM=;
 b=YUhY84UJUs83x7Ook2N/40Wgq+Uo0ndMcJPvQhLgJe6XHagmIcxN4H1+ieYz/OCVqs0amy
 afDToOjrLG4wp9/4njP5Mk9A+hbrb55GpVaeI3EvSqB7hy8TobpmlQ7bTxvay99drDO8kE
 0JMMo+tY2/BnhKsX80OSrFDQXRaOoLI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-48-H0twGCjZNyyqwBNHnPmx0A-1; Sat,
 2 Jan 2027 07:06:50 +0000
X-MC-Unique: H0twGCjZNyyqwBNHnPmx0A-1
X-Mimecast-MFC-AGG-ID: H0twGCjZNyyqwBNHnPmx0A_1798873609
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 65F9E1956089; Sat,  2 Jan 2027 07:06:49 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 575B01956088; Sat,  2 Jan 2027 07:06:48 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:40 +0400
Subject: [PATCH v10 22/26] hw/display/vhost-user-gpu: free the pending
 scanout surface on reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-22-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1005;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=VwCAS9sMJevTcWwiRgT9t4APAeX2hrD18huLPHE9v4Q=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG9jJEHVuUp75M5BOmExNvqaGaSJaPtYzhMt
 GFViXp+tu6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5URWD/9qMNQ6Sru8u2un9unMhlUG1OpvLIlK72ab3LIFIogvqo1/Rg6rM3j/W1uj5xA78CCxNnU
 RNxFuO9ytbLcArFIAhsTiIbQmyzzP7WHET6dp5GNkAzL9gl/1yk2sC6FRT5vp5YO0SIR/5uUK+6
 xpGKSwrZnveugh0rKEA2uQ2G2h67CgwcrQ3K16fVnvPlgs/T7YIkifXKsGO1cMTIkqJ3JVy1HbE
 yDPXVVe3Pieb2W97jRKi19MK37OyldlA8Uo99O2URTNlfnE02Jon4QzMzyAV92YnX35cTxAzbiZ
 QngPTdx5KTZhcFv/P857/rOtp0uFSGpfSsG3Rw5NzJPANzgRo0UtXb0RlzNqu/uEidoFCWo9Ykc
 aJcTKHSm4rccr2tLlUiTWr9+iHNi02Uzs3nJ9q/SFu9hJ4Xy6sww/211WfuIMY/ytbFFX9Oc3Ja
 +PP1LczJPkv1JlGGoOuUZN7HDPdyDNeYlJKx8Whuet+ECJY0XBTi1fwV+H9QUES1P3TZj45xfzk
 w1Hr7U25vUnN4qzP7167HoQsnsVpo/Hl+8rVIfQYOhZj+Ck28steG0VUaJIJHtWykn3LqjOs0dr
 tX8eqPqKAG7078ZDL+yOg0UVkBeqcfLTR3Q9aM5Js+KpPT8m92d1b48w5paPxBc3NX5vKvLq1vD
 Oz6uUw8IXCi7VPQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_gpu_base_reset() clears virtio_gpu_scanout::ds without freeing
it. A surface created by VHOST_USER_GPU_SCANOUT and not yet installed on
the console by an update is leaked on device reset.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index e30b1bb664c0..93107c94d30a 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -746,7 +746,11 @@ static void
 vhost_user_gpu_reset(VirtIODevice *vdev)
 {
     VhostUserGPU *g = VHOST_USER_GPU(vdev);
+    int i;
 
+    for (i = 0; i < g->parent_obj.conf.max_outputs; i++) {
+        vhost_user_gpu_clear_scanout_ds(&g->parent_obj.scanout[i]);
+    }
     virtio_gpu_base_reset(VIRTIO_GPU_BASE(vdev));
 
     vhost_user_backend_stop(g->vhost);

-- 
2.56.1.663.g77904e546de3


