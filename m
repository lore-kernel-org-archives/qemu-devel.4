Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7053A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dtIVwB9t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqdq-0001uX-Tb; Wed, 30 Dec 2026 05:10:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqda-0000ur-Le
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdZ-0005VC-2l
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625428;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GyKgx89jMk0Qoc0YCl4Y04qaLhbJd8FGGfafNbV+/Os=;
 b=dtIVwB9tdMdbRuSRvyI33vxs0/ld4kGgt2VpzV2+67OJZf6IPGm4HEfeBl/PjyooEAKIq/
 nb/KywNMQal9VMeK8RsIoJ/U9mj84G50Ar7aAVO3/FeQ7PeJ83T4pbW4bb27Ly3A3Qzvz8
 UpRWNJmLBd+2rIbedYOHUuZUF66Dx68=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-516-9reaZbYfNrinqpbtaZdIcA-1; Wed,
 30 Dec 2026 10:10:24 +0000
X-MC-Unique: 9reaZbYfNrinqpbtaZdIcA-1
X-Mimecast-MFC-AGG-ID: 9reaZbYfNrinqpbtaZdIcA_1798625423
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A328A1956094; Wed, 30 Dec 2026 10:10:23 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 94D97195608B; Wed, 30 Dec 2026 10:10:22 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:09:07 +0400
Subject: [PATCH v9 24/25] hw/display/vhost-user-gpu: honor the dmabuf
 scanout origin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-24-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=950;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=r600LrP9ar08z9aRDmKDYZWMkbw7glb3+fBK58Yu81U=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg8uN1c1A25IWi0kqFPcCv57C7/nABES0yiN
 AzhbvLUEZiJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYPAAKCRDa6OEJdZac
 5UE7EACqqjGpc9Eh+rAVbREH7ln+ep7N3ll5cuf82nMTeqtWoeIRBROh71XYU5ALxzGEFr437Qi
 F+NwAXA8XYIp37xDJidqTZhFiMePqrLk8b3NecjWyJfE3ju4p6MICH1Jlv7ZERBDdiIZGxP9vd6
 hnTU6voTO9w2yS91OhhmHp7pBnaYPeteFErneyKIa9yZZY9CKo0JyCo+3ZKnA5grMsckWcOQAuZ
 FCGsjYI1B/KAJ3vHI7FfrpUT30CQN5UiPH1Mf2pBnmuPu1zvPgSfJ/gEO06bhhxJ+MI93IEOD4t
 aAEODbOpxHndv+DB7Vf/j7KG+H9eQx8U9U19DTkLuJeOMy6fmXEzGcDWXEAKyNSPvotv5V/bzJF
 tBL9i5vmp2xjR+NPE/zFhwu03Wx7B/6Hlzz9hDufDzaTYLP05s4E6CAuhyQLlTYT9XPGiT2Vqk2
 aviDgO5Nryh44bgdJvYeA3ryx9wQvWX/408CVeLamwvMVgrUyE69NUfWJah6RDrqEXncB6Go1cA
 jhKYywVTt1cvatmtJHoxyoKVuk12wE8KeiQG1GV3DXeLVjz1HEIPxyWJJFQSum/mguWkMCyhv13
 CUbYQ8P2H2Axquy9Mu291jNsdCenRx/uNvZCaH8vGxyzq/vWmJiSLuhXafH0w6uJaSB5rH9c6gT
 gT+ZEbLX7a/mDRg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The scanout location within the dmabuf were previously discarded.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 345dbee28065..e1e693f5d4e1 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -367,7 +367,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         vhost_user_gpu_clear_scanout_ds(s);
 
         dmabuf = qemu_dmabuf_new(m->width, m->height,
-                                 &offset, &stride, 0, 0,
+                                 &offset, &stride, m->x, m->y,
                                  m->fd_width, m->fd_height,
                                  m->fd_drm_fourcc, modifier,
                                  &fd, 1, false, m->fd_flags &

-- 
2.56.1.663.g77904e546de3


