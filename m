Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F24E606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MQQq+5Ew
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtDU-00065E-SV; Sat, 02 Jan 2027 02:07:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCL-0003fA-9G
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCH-0008QA-Gc
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873594;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Bn9ajHPYNpEpG44IJnXT0NUTuHOG2X0nTP9+TCop4jA=;
 b=MQQq+5EwyEr0UNxhvEgsrRaJJxaWaDzLdzlxeYxvSkah3GlJtiStGfstZ5sh5861Lnk2jT
 RPY4Yvl+fdvUGw6gxToCc4Ncz8S4GSSYs+ghxt9QTS8+oIO/BHjCW7IB34m5mMM/CrkXT0
 B1X6sMfOJgVphgogLpAnTN+wPpGSO1w=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-348-OEBGhoNvPeGGlRbFHbSlhw-1; Sat,
 2 Jan 2027 07:06:31 +0000
X-MC-Unique: OEBGhoNvPeGGlRbFHbSlhw-1
X-Mimecast-MFC-AGG-ID: OEBGhoNvPeGGlRbFHbSlhw_1798873590
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F215B1800349; Sat,  2 Jan 2027 07:06:29 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DED4D1956088; Sat,  2 Jan 2027 07:06:28 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:34 +0400
Subject: [PATCH v10 16/26] hw/display/vhost-user-gpu: keep the display
 socket while running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-16-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1413;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=JqfTtdcbJbMMy6K5egBaHcI/yWP9np6lUsINDj7cvwA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8eZ7KM5oiVzkHxq9Ys/Xf6iX19STjIoxP6
 rF+oF4G2D2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5QnfD/4k6f1oxQ6wViomnIT3nomh7OozeLL9k0w5aZ3X9qpL9LDFgG7FOgJ0yHpTraSJwPU6bag
 6oBn4Jq/WQTRmDstNN4QGVop2jNzG1d6zwR+sgKN/oR2mQWDZhFhSA70POeSppTqtX0li1M+/Pz
 AhyQz89hSYiWizpzR9k/rs1cS6pDfUBE3tcxoGERhBPNm6QohhSaUFk0ui+GgboDwtXVigcsp+G
 /xR+CEx8l2T7euZKomle+hYLh7+rYu4Iji8f0cG5wlcQ6ztaE+3IlEcz8VxPG4/V5aOhcSaGDl3
 h4FwbubzydemEmQp2HGbc7Ui4D6GVVfG4TKNa0Qp3hJRaSUA3+7iFPzb5xAO6sMgh7gqPAGVPIN
 5uFrOgoJtYwN646r3hVjJhyE1N/bzD1CqOIPjFSi2tYimcT7N5nMK3BgArplGpW9wgjoiKeTURj
 NVmWAPlkvzeoegAefjD9Fhv1mbe+0S6y1cgf2YpM0BlUKZJCbWJypOkHVhXNC8OYFKbqMrzeip/
 fsTlkWv0ljn5v21h0sTpc4N/8xncRzbwyc9cXW0AC6tov6rpv7h8HXEQQQlEc+JfXoddpLAS5rR
 +KeTq75nbP+vT8ZIyQ3PyBUSh89qG5AWi1mCLycEd+BqtdLo3bIddOgNqIbaehU8xvCIy/Uiad7
 NJiH3s0see7T7lA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

vhost_user_gpu_set_status() creates a new display socket each time the
status is written with DRIVER_OK set and the VM running, including when
the device is already started. qemu_chr_fe_init() then overwrites
vhost_chr without releasing the previous chardev, which leaks along with
its socket, and the fd handler stays installed on the previous fd while
vhost_user_gpu_chr_read() reads from the new chardev.

Only create the socket when the device has none.
vhost_user_backend_start() already returns early when started.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index fcb4fe5c94ca..80a5ec61a630 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -591,7 +591,7 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
     Error *err = NULL;
 
     if (val & VIRTIO_CONFIG_S_DRIVER_OK && vdev->vm_running) {
-        if (!vhost_user_gpu_do_set_socket(g, &err)) {
+        if (g->vhost_gpu_fd == -1 && !vhost_user_gpu_do_set_socket(g, &err)) {
             error_report_err(err);
             return 0;
         }

-- 
2.56.1.663.g77904e546de3


