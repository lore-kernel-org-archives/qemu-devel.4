Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94871606A33C
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kfz+rd+9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=D0dPx546
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIox-0003ja-SX; Wed, 23 Dec 2026 04:39:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIou-0003h1-Km
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIos-0001JT-0O
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798018776;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vS76TaSFB6Xu1Q8D4DM284X9sISnjE3yanX0GsETOQU=;
 b=Kfz+rd+986DyRMH3t5vs6xqmnvr/s776Dqu3GtM+xCJ1fAqpLyTporXmWgGfvNtQgLIn/z
 bBwUHjcJK6MgMYcRqB8azz/FOJqiOm3km2dfbeG842G2kTS9KnfdXl/VH8leiauYmG08d6
 nuIerZh6OTfvncUVYHi8EF2CwunOypA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-gyYDdqSCM3e2nTFsCehFxg-1; Wed, 23 Dec 2026 09:39:33 +0000
X-MC-Unique: gyYDdqSCM3e2nTFsCehFxg-1
X-Mimecast-MFC-AGG-ID: gyYDdqSCM3e2nTFsCehFxg_1798018772
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4aae099f5baso1102462f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798018772; x=1798623572; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vS76TaSFB6Xu1Q8D4DM284X9sISnjE3yanX0GsETOQU=;
 b=D0dPx546b7bFVyMQhrSaCDNvBOcTIWNMXhtbezkyBKjccmDeboCtMbtiWE8jEqELZB
 9dNvyCDftGXgurIHSjoB07/9cyhil2o7N+9UG3VqYB22mOI3iKhjW0PoxmHhfHgvjpNZ
 P42Kcgtgq/8CWeO9YuoAKeJam5iKPP0RAoLamnIGEpGKUPBc+mOPaGK6y+w1x1BAg3SV
 yGJCJ2VNZl7lVg5c9hIsKkXjEu102VNvg2NguoZn/HkZBTXljFRCCT1Xc3X/voZ86UH3
 N3zL84pHyy700s3CAyX7rXTWEtDOSrps22aFGuyoWFo4aLSoDYpJDbvgUGtGqavbQ9GT
 cBnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018772; x=1798623572;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vS76TaSFB6Xu1Q8D4DM284X9sISnjE3yanX0GsETOQU=;
 b=Z2xlCfFtivCKVvkpUBNpnbIkyCq90Fy9by+aEJsO1jOs+eKt/UTyJkbp/bU0pdPy/i
 FWFhWRD9ZJ5oi1MwU6XA+qdPIk2C5vv3JBQ4ngKcQoio3XBiO4DwNWBMaRu3Nlx5pB1j
 H+bDhH4evR1L2gEw7zgEMPNpXwpJlxr/+HIJgepPp07rk1PhBy5YyuNAl2VdIi79ljzP
 lz3PBtTBw9I5XPlA7/kL5BILunrhZcfeJdyWhWfy5AZMcO4pjuNzOeNZ81oAiIjDZxif
 ypTHF65ZqKG1PHKXiSY2Cemkrg65e6QHIiN//8eNwWL+7U7salywUDtn7qVdou4zkYUm
 JUbQ==
X-Gm-Message-State: AB4q+uHa0lp79vKQn6VbyhTLgIO2gHQc5B32cesGnKY+OWnQZCN9l4nP
 bymcG9dQ79b2vhUIRFUZxdybdW+KDjFnfwMQefuUfCXRxKjLyHNZV3092FA3URuTEp2ymVhdld9
 Npmnhb9agsbi/gSfe/X3mUmnFdUqPpLnfdw0terR7aG14RUeCTR3mkx9f
X-Gm-Gg: AZFdTZdDoHfvU7sSaxQ7Xz1P5Ajbf+FEqRBNUJNTvoJl0xxHONiskfYICUpmbsmfcTC
 2FhoPD27YzLrqRVkSclde9pJ+egON4fp/C6hYnrWEHhCUkP9cDjFcpHSILDzJyu0X3IsePcKfd4
 JJ0Cle0u7W0BK8DXHVu7lz77lfwNKJ59cP442BGpsS9EIDkHFeUjOftaMbmqtSu6y8u7dsqE9F3
 ZcMjGVMYl4+QF+jqrAUIfTZID2XmmY+bzcvLHubxdgIaDXKOBn6ik7+lNLZzr2VnSu+bbcMGTnQ
 yx+NI8KCuJgI67QJuY1NJV0yddk+YgC186aeGp94pHuH1Byeu+FgqqwBGv2JaGakAetLbOQ+CUi
 kpMPAzgAwlHOfi9FI44RJ73wvQ4SW1DfqjU4G1Oh0epr1TJjfeIZBDQ==
X-Received: by 2002:a05:6000:29ca:b0:4ef:575d:e0de with SMTP id
 ffacd0b85a97d-4effbcbf677mr5798684f8f.9.1798018772126; 
 Wed, 23 Dec 2026 01:39:32 -0800 (PST)
X-Received: by 2002:a05:6000:29ca:b0:4ef:575d:e0de with SMTP id
 ffacd0b85a97d-4effbcbf677mr5798635f8f.9.1798018771414; 
 Wed, 23 Dec 2026 01:39:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cd030asm28766998f8f.50.2026.12.23.01.39.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:39:30 -0800 (PST)
Date: Wed, 23 Dec 2026 04:39:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 1/3] hw/virtio: validate EVENT_IDX and flags in
 virtio_packed_should_notify
Message-ID: <20261223043912-mutt-send-email-mst@kernel.org>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
 <20261223-b4-virtio-fixes-v1-1-f488396448fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-virtio-fixes-v1-1-f488396448fa@gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 07:36:23AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Per OASIS VirtIO v1.2 section 2.8.10.1, VRING_PACKED_EVENT_FLAG_DESC
> (0x2) is only valid when VIRTIO_RING_F_EVENT_IDX has been negotiated,
> and flag value 0x3 is reserved.
> 
> Currently, virtio_packed_should_notify() falls through to
> vring_packed_need_event() without checking VIRTIO_RING_F_EVENT_IDX
> and silently accepts the reserved 0x3 flag value.
> 
> Ignore event suppression offsets when VIRTIO_RING_F_EVENT_IDX is not
> negotiated (notifying unless VRING_PACKED_EVENT_FLAG_DISABLE is set),
> and report a virtio_error() on invalid/reserved event flag values.
> 
> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


nice to log an error but how is this a "confirmance issue"?

> ---
>  hw/virtio/virtio.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
> index 70779fbd56..2f1a6bee19 100644
> --- a/hw/virtio/virtio.c
> +++ b/hw/virtio/virtio.c
> @@ -2691,10 +2691,17 @@ static bool virtio_packed_should_notify(VirtIODevice *vdev, VirtQueue *vq)
>      v = vq->signalled_used_valid;
>      vq->signalled_used_valid = true;
>  
> +    if (!virtio_vdev_has_feature(vdev, VIRTIO_RING_F_EVENT_IDX)) {
> +        return e.flags != VRING_PACKED_EVENT_FLAG_DISABLE;
> +    }
> +
>      if (e.flags == VRING_PACKED_EVENT_FLAG_DISABLE) {
>          return false;
>      } else if (e.flags == VRING_PACKED_EVENT_FLAG_ENABLE) {
>          return true;
> +    } else if (e.flags != VRING_PACKED_EVENT_FLAG_DESC) {
> +        virtio_error(vdev, "Invalid packed event flags 0x%x", e.flags);
> +        return false;
>      }
>  
>      return !v || vring_packed_need_event(vq, vq->used_wrap_counter,
> 
> -- 
> 2.53.0
> 

