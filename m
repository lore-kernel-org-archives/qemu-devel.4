Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CFD606A6B9
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NnN72FQh;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Maod6Xmt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgKx6-00020L-Rd; Wed, 23 Dec 2026 06:56:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgKwz-0001zX-Kd
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:56:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgKww-0005LD-UJ
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:56:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798026965;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=TbxlqkpBZrF6tYtbk3W2dAXPHsaQRhrdXfnGcqKqso8=;
 b=NnN72FQhgWTVmZluh0dAFpulIymBKQp8f+zRqH/GlDMoHAiXdi9dWSqoIhsIApPYP2PmEA
 BnvrqOkb3UHYip8iDBK0dNMMMDtozZwB00Q88GXhfzpZv5FQncCNd8+xCVCSx7+7krl1fq
 Lcpnj5wtZtbGNpynfpNcIZSAndZsWe4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-aHrMfOu0OpOnF9CAzdOZdQ-1; Wed, 23 Dec 2026 11:56:03 +0000
X-MC-Unique: aHrMfOu0OpOnF9CAzdOZdQ-1
X-Mimecast-MFC-AGG-ID: aHrMfOu0OpOnF9CAzdOZdQ_1798026962
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4efda21ee5aso1368133f8f.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798026962; x=1798631762; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TbxlqkpBZrF6tYtbk3W2dAXPHsaQRhrdXfnGcqKqso8=;
 b=Maod6XmtuKhGL9VnOiREiTyJwyvCAsNSKZ+NVsMbHFFkiJBW5Ubd3x6DxJPyd28m6b
 ES8gTs59Xo0zVPczTNlCyKta85aNyUMDolqZXK2dHu2lFPYf8ZO1g+AuSoI/njmhVh/r
 6Kd3/gxNOpZaxiddGsAmEaR3I9bQIdKZZ1Dpt3ktoddcceKyEuebNOj/c1PuOBycz6PY
 y3226Ux48m/S40n2hfcTCnqEjnGzps6ZduaP6aotwxTq/C1wVY5jfLH3MS3T9dT3pBpl
 E6fWZXy4n+vyx+7TH0peEVvkYarxVkDPdddO4kzpnQmWXclXReOunFXk6Cbth2zkweTr
 A7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026962; x=1798631762;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TbxlqkpBZrF6tYtbk3W2dAXPHsaQRhrdXfnGcqKqso8=;
 b=fCktI3wh7m3swakkVz6WbNMY0PEidGPZvBVooqWNBJ1YsBnVLg8zu8KCTHv4Lsko54
 e5Wwvimc4J4Tqzuh7vJ1mcWWPrefhP8gxGwXb5Bw1e3VXJJUzUBJOcF8DuVPrLOYJ2wD
 DlPDvc2nV5C8mSuwBCKxeRFAGyMQvM+mDMEBJA6ioxsgG5tl0M5LgNV/iYVweVlRhqtj
 FgDWgZzkKunf7Uzwqd201swp/FzHfjprqwslp17O+boRPpJ8AML0qV8Z10DlOTZnYCeT
 mBXgkLEagc5SA62gF8qA1VP7C4Zqat/DZ4n9bRzfCE+2ts2KIUFIqu4sUASWmnDvwFpN
 ScIA==
X-Gm-Message-State: AB4q+uG9m79/nwfs3RdkGcZNdMK6xlQOQRgyvMrQacLN29EDp0o1DZw8
 dxCKjJWpCDWZHe8ri4a0kxD9ohtiJX6MxbuOgkJ0B9ypwpO78p40DG+bVal11UaxLDmg2N2gQdI
 ueW7trrJa8X2lNvQWsMaIPlp0ZMNuUS6rqLHHQ/lmAgemUlsxOd94T7ek
X-Gm-Gg: AZFdTZcUE6/3BLsypwZEm9cH7VA/auLwnWrqSF2L37RjhOHGOBtXUsF6n7QlXDzDALx
 NCpDAEDG8b0qWcJRtTk5OR3YINAjJln8Q5MEMyimtGgbAVCjTPckyGipQifL2gEUzqClOwMHAwY
 +U+Q5vPtoIjzXRhNCocAiFXFM0AW2Id/vt2L45HwC/1BvXOE4WKKTyNIwbJnfAIbWvLmK5/4dRg
 RPWNR+FYRreyn4/pcWXnw0/kGbhCIglH9lDY6WBtTuIQLHhDAkRnbN3p7FF+6GKqwY7q8nYM/w3
 VnGmYl307AsvWhTWvQa+6nmCvwjABh8AUuchinfH2kTG6p8/pQd0biHHdENO2UxTKN2iCD7CYxk
 34Q2Oon2nBKFkYsZ1tRMTE+7/hENT6OZHY0YUBxn74JoEMxM34S4FAA==
X-Received: by 2002:a05:6000:240c:b0:4ef:fae8:75cb with SMTP id
 ffacd0b85a97d-4f00e0e0c6bmr10159425f8f.47.1798026961639; 
 Wed, 23 Dec 2026 03:56:01 -0800 (PST)
X-Received: by 2002:a05:6000:240c:b0:4ef:fae8:75cb with SMTP id
 ffacd0b85a97d-4f00e0e0c6bmr10159350f8f.47.1798026960999; 
 Wed, 23 Dec 2026 03:56:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm20912016f8f.46.2026.12.23.03.55.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:56:00 -0800 (PST)
Date: Wed, 23 Dec 2026 06:55:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH] virtio-snd: reject period_bytes == 0
Message-ID: <20261223064519-mutt-send-email-mst@kernel.org>
References: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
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

On Wed, Dec 02, 2026 at 11:49:25AM +0200, Manos Pitsidianakis wrote:
> Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_bytes divides buffer_bytes")


could you pls add context why are we bothering to fix it.
The work item "malicious guest" does not make sense.
Something like "With a buggy driver supplying 0, qemu
currently crashes. Not nice for people debugging drivers. Let's
log an error instead". - Is this what is meant?

> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
>  hw/audio/virtio-snd.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> index 750f9b961e..c39d0299b1 100644
> --- a/hw/audio/virtio-snd.c
> +++ b/hw/audio/virtio-snd.c
> @@ -380,8 +380,9 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
>          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
>      }
>  
> -    if (le32_to_cpu(params->buffer_bytes)
> -        % le32_to_cpu(params->period_bytes) != 0) {
> +    if (params->period_bytes == 0
> +        || le32_to_cpu(params->buffer_bytes)
> +            % le32_to_cpu(params->period_bytes) != 0) {

Please:

    if (params->period_bytes == 0 ||
        (le32_to_cpu(params->buffer_bytes)  %
	 le32_to_cpu(params->period_bytes)) != 0)





>          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
>                       "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
>                       "Got buffer_bytes = %"PRIu32", period_bytes = %"PRIu32,


given this is guest triggerable, we return an error to the guest,
and since you are bothering
with cleanups - it really should be LOG_GUEST_ERROR, should it not?



> 
> ---
> base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
> change-id: 20261202-fix-4998-2ab25ed6c9e7
> 
> Best regards,
> --  
> Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> 
> 

