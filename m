Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5C2606A685
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aJBNDu0g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtBf-0003Rp-Po; Sat, 02 Jan 2027 02:05:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBb-0003RT-Kv
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:05:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBZ-0005Zi-TR
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:05:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873552;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h4R6wt2NdibN+z+GVVcGYq9WNBzxAopaujTbTm9r1WU=;
 b=aJBNDu0gF/2Iu9vbVZ9XBCxDvsN0VK2dXCquwQE0UThScreT+LRrcioEfoohlnCI3p8nVU
 /6QHrkgyc4R2vTKM1HFee9e2f013T3OQOU87RYEsebcElNVY8Zy3M70pdmaJB/UJFNJZem
 BPxXK0XodXhvGIbhp+0H8lzfYD3Zch8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-367-72eCxieuPbSjjfthv0YY5A-1; Sat,
 2 Jan 2027 07:05:48 +0000
X-MC-Unique: 72eCxieuPbSjjfthv0YY5A-1
X-Mimecast-MFC-AGG-ID: 72eCxieuPbSjjfthv0YY5A_1798873547
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C2150180056E; Sat,  2 Jan 2027 07:05:47 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 07A6118005BA; Sat,  2 Jan 2027 07:05:46 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:21 +0400
Subject: [PATCH v10 03/26] contrib/vhost-user-gpu: don't raise SIGPIPE when
 the frontend goes away
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-3-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1017;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=D2BC3Zz5JP4LpgxeIcCEhTCKrarRIc9l9vQyrE0ZL78=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG7HqKJPsZWpLAkQZG2feSuRDoa9CqfFe15/
 RAIhgkboVGJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihuwAKCRDa6OEJdZac
 5Z4GD/9AinUMb1IzmXRz9rErMTpFzduRZcA1kBQOX2ZRYx9O9YUEGtBQS8ADxI/qejQE3fL82YZ
 F26MuA//s0i6S8+yGq8I3NUyOkEmb7v9pygk34Grt8VNUzUET9hBd42Dw5ibswn0i1m3SGuVpLG
 KESN6i/KAWdLHshCcppCChLUFnRYVnPf4FD/Pl5v9xz9tY+YFfVsRdHx9ZR0yf+3UTveQuBTwBL
 i0XIhihz1PLB/EhNABH3/ZirvnNiwHKzcuhzMdJRGWLRtCpaxvb1VLZtFJOUHf+Td5z0o2Deb+c
 m42sQSLphr4wjSF3aXgOdFTQdNZW/N33CoPqBwczeWD9Y7jruEtns2u8MMjo+snQJiOut/UfeMS
 CyAu7M4v+S1leWdvoGa6CeMrH7u/qdoyhH6aU9zxyVa2tHZv0H1LbkQ/QfjW5Q4XwsogsQhNAkl
 kg60thQI6YYC6eoO8UFwgSjLvnr5a/G5bn+M5O9sll0BLfzsWkGaBy0LVI1yo+Ts3t/8ePC16ye
 s1ELyNAcD8idr6fLc7Pe7w6oZhl4K3xC3jYYtsLRt7sgbgrIhgmn4KcE9Ck7qnczn07AseCO65e
 YouvOn8GLggSopHiW5O1flfJwn0oQK3opdyrH6PA4XpL8R/BYGoPMITl+zpOYfDXoWPq/2wkvKa
 +YlZL58Q/AfQ05Q==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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


