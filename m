Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C70606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DCzapUlv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtDU-00060Z-5M; Sat, 02 Jan 2027 02:07:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCf-00042S-Un
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCe-0001W8-9I
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873619;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RTWb+Ww0zRv2CcIZ/kv+0RyTFDaVJv23Fnuf4BCQp1s=;
 b=DCzapUlvK/lsvQHFiBUrAd3BWWASkh3RLWyj2X2sdOQ9QJAikmr/XiixKmGZY3/ImZMeo+
 HBJ8J0szaizxJPbvbuTY6fvJw2O46VtYp2MQJNmVgcA3RZDGUwOTv11I7IXi70SQHZ0Yoe
 HEcz5Kqnpmx2gc1iUyy3GJpmTkuPiAs=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-29-hFlEfepnMCi1_3xUsTLEwA-1; Sat,
 2 Jan 2027 07:06:56 +0000
X-MC-Unique: hFlEfepnMCi1_3xUsTLEwA-1
X-Mimecast-MFC-AGG-ID: hFlEfepnMCi1_3xUsTLEwA_1798873615
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9CE8C19560AD; Sat,  2 Jan 2027 07:06:55 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8769437535; Sat,  2 Jan 2027 07:06:54 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:42 +0400
Subject: [PATCH v10 24/26] hw/display/vhost-user-gpu: honor the dmabuf
 scanout origin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-24-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=950;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=kixPk+KyqgXiAgJ0hN8hbOBiWN9u6mSEdXvcqpChq+o=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG9KZ7xV769h+XFDzpCHKi0V8sYjxw2+HWT5
 L17N1Ab0jmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5fTsD/99UN94OqCB+hnnKmlQY3FZ9oouTCiehBb3J6IlP4bHb+yneg8EX7HU7a71lUTHzbc0FDp
 y/gJ/jW9HfdD2B1bn/QW1PZTYbOq1pDwY5YcL0BdsAAK3tLAZZpUchsJHEbsqls6/F7pHv1UCz9
 IzRc/Nuf+kq9yAAL4535uELc9QXQ+kXZJQ+0dw8fumOQXyULv8D+OCZ55Tr8lUsjb2qOGewGjRS
 Bh0nlKDiRDIWUfv5KR1rJnj81O7XqY8IoiTQD+qxEZcOTTnYmuy9vq8H10ZgV07D15YSd7n1QUY
 a8W7j88CMLhUGwKk6YCj2uCX00NevOiwQWmpMAS4btKRw2StbRlmEuNLQEKVo88h5VbO+xH4suc
 hXTsYDZJO1UKNSg5HGG4DqY4Tfr0Xzd6G59BrjM3c++19rEZ7YsIxr54rRg8pVKi9CsCJKU3Bdn
 rmXMZWf6rCVrKAkE/g/ae4aglhsSLoRhYhC8O0B800BueuBrfWbeduV41+t7rWrpBh2DGVb8yyy
 kU/ROi0rK9t9L1Fxcr057AFt1ZYRF1lB+ruZw+o/NDioP3NxvbCKIaBmqQ0zKt4a78EgOzZ/4rQ
 p8yt0djfqHhCc7BMwH1/vnH53udI854Mi+siKLTb4KGjeOWnKoGthtgo1br2bvfz/6P/OJ/Ny5S
 0nLXYkW5pqZyDUg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

The scanout location within the dmabuf were previously discarded.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 27f6f1e0a772..0e92bb870c0d 100644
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


