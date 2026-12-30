Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8413606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JD2GATDI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqcV-0007s4-UB; Wed, 30 Dec 2026 05:09:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcT-0007rg-HV
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcS-0004MJ-5G
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625359;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h4R6wt2NdibN+z+GVVcGYq9WNBzxAopaujTbTm9r1WU=;
 b=JD2GATDIJTILzWIP552DPBIUNk8Sp+ZJIM2N8OPaHlQ6NFUyRz9WT9K6fWYyQzrtAeZKFr
 GaELky52f+88hYQ0D8ROEJ77UW61jMOd5KMBb4hqrIeo839xdgm7NzQ4T9/jXztZGHM+51
 YbbrBqd7vmJwOEGqvkOaP29ghmgjb00=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-350-sGzj72B6NwOg8oC9spVBRA-1; Wed,
 30 Dec 2026 10:09:16 +0000
X-MC-Unique: sGzj72B6NwOg8oC9spVBRA-1
X-Mimecast-MFC-AGG-ID: sGzj72B6NwOg8oC9spVBRA_1798625355
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 50881195608C; Wed, 30 Dec 2026 10:09:15 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E8685420; Wed, 30 Dec 2026 10:09:13 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:46 +0400
Subject: [PATCH v9 03/25] contrib/vhost-user-gpu: don't raise SIGPIPE when
 the frontend goes away
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-3-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1017;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=D2BC3Zz5JP4LpgxeIcCEhTCKrarRIc9l9vQyrE0ZL78=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg6sLKTkz2F2RxIJYSyNMgMAc8WP2JX/RA0O
 qqcUzZqSiqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOgAKCRDa6OEJdZac
 5ZAdD/40TvzErWitx5bS/MXJqs8J7+K7E7luzDw8fjB/ba64829rqYEmcG9GRcKu2s6PqIIWuDE
 zZLo4VSiVUVkf9AldYRd2TqX0A1z0TJGAkIUtdQcczqdTsxa5shXLFSjwA412PDBPQABcunejnH
 lVNlRgLmjYyJJ0XRhtbIt07VLcfYsOp4Q3zCpyxUNUlpR5wShvohKTgBcr6/6Es8R8FnhQGVdt2
 7LKrPzxiYIsRCHbQKcZLBTkYa6cRU+TyApTf7d388ReP9oVQvyHwcKuc1VI+URUaqlfcIWxYxRi
 e574I3J8AiCx3UkE2Gp2TEom22rl8o0vcBKuRps8dD4k8UwyVK4h6m/7TFEUtR/1p54aUjhTH/8
 ZKZAVmfyi2AZRrotcethqfiY1mcYHXC6esvG/0TBQ0FR6tlpI/XNU05KljHQedILvRVQqZcfVXy
 nLikWVndGFuChbxk97FmwKjC/u9kVmlKo+fQtA0guNZTfbQPRnAQA+9P+6QUnfB1jS2eVIqV475
 d4Nn9vU1C1RnS+t1cNvGh71V6zxcw5lEHvi3qyfUnHPW9LvYmA3EILfB2ftSE2JfDgsyBhE/lcW
 0YURl90DFBYbn+lQpjXv51Nz3QWQ73B19Jg1zIaNE9sMNjjxbwIp398/TNdCopC2zvXMkNEBVsy
 roenk0x6FtGBieA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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

The frontend closes its end of the GPU socket when the device stops. A
message sent by the backend after that raises SIGPIPE, which kills the
process since the signal is not handled. Pass MSG_NOSIGNAL so that the
write fails with EPIPE and the socket is closed instead.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 5240b171d538..19d6e4eed48e 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -170,7 +170,7 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
     }
 
     do {
-        ret = sendmsg(sock, &msg, 0);
+        ret = sendmsg(sock, &msg, MSG_NOSIGNAL);
     } while (ret == -1 && (errno == EINTR || errno == EAGAIN));
 
     g_warn_if_fail(ret == buflen);

-- 
2.56.1.663.g77904e546de3


