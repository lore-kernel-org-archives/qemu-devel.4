Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D46F606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P/cFHMll;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NnV5hAyJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfVc-0002aC-R8; Thu, 24 Dec 2026 04:53:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgfVY-0002Za-Hq
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:53:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgfVW-0007uA-3Q
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:53:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798105988;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/f4cG7hKCrCFlMiMVuk/slCdRHhwzT1pVrsZzmfpWhY=;
 b=P/cFHMll+W2OvHws6NFku9E685NfNZe1T73CSkcX9NGm3YRU5rNGOTnEzEVtePsOYrIWgS
 4nf3ZQcxvAO3SwHoES/Y7BqPPbUQBcbV+B3ct4o/6Unxd9vceRz0y6hn5DiMMxs6fF5Zrs
 GFBEmMDlhHTx0FVqU369ZxtYgTuZOBA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-575-5VTsW_IjNyWJ2moRFyT4Iw-1; Thu, 24 Dec 2026 09:53:06 +0000
X-MC-Unique: 5VTsW_IjNyWJ2moRFyT4Iw-1
X-Mimecast-MFC-AGG-ID: 5VTsW_IjNyWJ2moRFyT4Iw_1798105985
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bdbc44a234so23394725e9.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798105985; x=1798710785; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/f4cG7hKCrCFlMiMVuk/slCdRHhwzT1pVrsZzmfpWhY=;
 b=NnV5hAyJ5do7phrjboJhuvrwF2hjqIp3RCUhYmtzHnpGeWZzbgzrldNlYKWwkGY6TA
 c7oEm5o4FhMbMo142DlR/S+mcyBg+sK+VMqv+bNbLbdsuUSdoanGJonh6lT/cKHafwT7
 jO8IjZ8Emcsfj7kDjnngbepPMsxT7Qust7LZtUJMTCi2wrQEAEKiGpGCYuzQ/Wr2gPN2
 1PnU1iNCe1zShbUtGxv6+IFysw8xv2tbUsSjYISOLD5KQnBQkn3ewg1R/WfwHBK5HNha
 3kLYBnbWfXMZIiIP6tBFbj9UTdeMoA6tYKoox8yGW9y9usIF8RC02+mHC3/j7OOzplpN
 MwGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105985; x=1798710785;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/f4cG7hKCrCFlMiMVuk/slCdRHhwzT1pVrsZzmfpWhY=;
 b=JEUWdhulzN+JyuOfXyavBtVoj6bQLFj8AlJwIybknu+IpvKlLbC3VLlxcH8Qj5Zo8B
 LSKtxRJPyKxl4hUf9fjR3ddCyi/Immjh7BtjDM498M9liFlVeMIViAl9DjmEIUuoteaa
 hX/siXon5CXMNIe9SvqjW7gsnGw5J0EDSnHT7qpY5Cv8SRxapWksJEgHa6Bz9xCyaf5o
 Qg7xUBIFLlcL40I8fYqnZDN2cUqdx9Tt86KgK9HNUvcKrEElyzLYWrpk0GvAc7dlc6vn
 Y/Is6OsD5xcA2k35Cx37cEyH95rwYA1uqJ1qy+lGuZhvxFlBt5y94Li1Ip0BeedmFb7H
 JmLw==
X-Gm-Message-State: AB4q+uFCPXtsd73A4B0oE+3gs8eOQNJv+Q4kgG3nqO/ZfdTooK0q9kMp
 vljzUxQvI87jmkkpwaRjL7NwQr9OouJnr93Oh4WPA6egRoMyjRrVIitADmkbjPYYWXh+wdxCzFA
 VDUV8qCArKyyFU0U+/uCQfDXk51lQBpelfxTRucPJ2IhqLGv50GhsXq+e
X-Gm-Gg: AZFdTZedsmPvm/pene9hVxUJKRXVzo2m0U+gC3ZRls6u5rQKBk7mM5Lf083QbEn5vtA
 OKH2qOwupJyCTYrNKNIit0iB5KIk954Ne9tIQXrR72du/fErzmNyLNv4lqw7XQALt5M9ZNQZAcA
 P6BCWPxVxSzWkPW/d99jDQACj4A2Biw1mBIjr5tQf2ilI8kR9RS/Gmny69EeORjjwdzvD6cbHBg
 LhfMI6imFfrInr8seJJHaNQI28LCB9HZTYA5FziuVz94NVo7H4+k5NhxAjX2rL0gSFr63yLvI9e
 dEEAutcDClqk89NqAxxTtTapA1mlfk21G1St98yO7rLkUMbnRq90G8sdxfY4dV4EhZ3R0wngZKR
 lkrVXR6KKsq5X7s49ws6ZJBw3mhuJpX0LSI+wg16Fbwrn2xEEeafayA==
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id
 5b1f17b1804b1-4bdcf8b222bmr165464895e9.24.1798105984731; 
 Thu, 24 Dec 2026 01:53:04 -0800 (PST)
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id
 5b1f17b1804b1-4bdcf8b222bmr165464645e9.24.1798105984274; 
 Thu, 24 Dec 2026 01:53:04 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm436948585e9.7.2026.12.24.01.53.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:53:03 -0800 (PST)
Date: Thu, 24 Dec 2026 04:53:01 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 1/3] hw/virtio: validate EVENT_IDX and flags in
 virtio_packed_should_notify
Message-ID: <20261224045120-mutt-send-email-mst@kernel.org>
References: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
 <20261224-b4-virtio-fixes-v2-1-3ba57d4dc0d0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261224-b4-virtio-fixes-v2-1-3ba57d4dc0d0@gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:40:25AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Currently, virtio_packed_should_notify() evaluates event suppression
> offsets without checking if VIRTIO_RING_F_EVENT_IDX was negotiated,
> and falls through on the reserved 0x3 flag value. As a result, a driver
> can unintentionally suppress device interrupts when event_idx is off,
> or pass invalid flags without triggering an error.
> 
> To fix this, skip the offset evaluation if the feature bit is missing
> (notifying unless disabled) and report an error on unexpected flag values.
> 

This log is quite misleading. I still don't know why
there's a problem, much less whether the fix is improving things.

> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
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

