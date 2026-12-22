Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC651606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P34cqHgP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=biBLbWzP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1HA-0002V9-Ad; Tue, 22 Dec 2026 09:55:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg1H5-0002UZ-Tw
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:55:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg1H4-0008F9-9V
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:55:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797951333;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=R9EOoxCbKhLf1WzX/aFgosm37gIP8VwJKRGRu/Y/C/8=;
 b=P34cqHgP8eWXFx3DnzQy/o8ax3kZJCRThksY4kQCJxyLK5SY6ABr8+PSLgrQd7l4DxFkL9
 xGUbNkzUregVGn83hqNNt7kJqFNj6m/l/LMJwy6WpZk1BtFL03jysHWcnW35E6I7YqzOkM
 1bDABa4p3NvD4sCCM1/F5mmr9ucfGWM=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-116-SGpSJj77ONula2yPI6hwaQ-1; Tue, 22 Dec 2026 14:55:30 +0000
X-MC-Unique: SGpSJj77ONula2yPI6hwaQ-1
X-Mimecast-MFC-AGG-ID: SGpSJj77ONula2yPI6hwaQ_1797951330
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-56080ba06fbso12001541cf.3
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 06:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797951330; x=1798556130; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R9EOoxCbKhLf1WzX/aFgosm37gIP8VwJKRGRu/Y/C/8=;
 b=biBLbWzPYF9ayR5cLTZr3ZkGMUVtVtWSw/r49jwhzYJif8kyDSSUUO6kQrcX++y5pw
 PBzDC7jd7vhbHxMz9+E0HczCKcFOl12zeo2fXzQQcSBoynGGK7nEIC8Y48vU3IiTrSzw
 XzB4uGS5PsM0m0ZrFrkIzbFWFhJVYYCLDV7xpn4MU/ZXXBSOlWSmbiUfF9QQ/ICjIkH6
 ffjBgavl02L7Ju1JtTzHmoBXojhaAj/hNz0vQxh//LStHLhzoeaI2LOulxbKQUBa7ZKJ
 nGS9dcA+sZiZYqS3xqfIPr0Qg8L3kFc+wkqDHkhyJwUrK/LhUQzr03JJImDj4PMseL83
 Ylwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951330; x=1798556130;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R9EOoxCbKhLf1WzX/aFgosm37gIP8VwJKRGRu/Y/C/8=;
 b=us5Gk+p8TaNdwbiBk+d5/ZdXvy613GcqvWMo3Hv3IwJOpEpZZW9YOQg3HiEZLt/ifL
 Mxl4spdrVtmazLMBHkoVhOb1ZuqrI1K+O+HntYwGSF+c2magDbe/0Dw20Q6N0eAz+8Q5
 6LAVQtUne7ZjdPslKYVPFF9t0vPZS+lUu9DMY0rI+Sr4fi/F+AIy2t16OIkPNVVgzdRv
 gF2T9/lbp1kkzSeWw96vsshw9RPY4uXS+fsOdB3vT7olngE0BMBYl3zdCAd+mvNCjpnS
 a4lq69B2wuBuG+sENQ7yz+/klXWtEwUtEDOlJY0UJ7XaMkPFWbKOcyQjAFTROhQS4LI1
 xHtw==
X-Gm-Message-State: AB4q+uFwKwHw+WQzuIEFFYMht0Egnv9YRHER9+quVQrrPJnNb44jLBx+
 BuIfJ43w6DsTpJ2VnoFfiGRFikv6wYNX2Ofnvn4KMDYHF5Wbx/rI8JKAhuR2+otOQ76CvKEdL3y
 +fkakKwy42kqv0u19rLCoKmDawUA0LHCJqHchcVUQZEvf/lryUeiTvc7XDS1HKJvx
X-Gm-Gg: AZFdTZfiPC+vogkiREmlPCho+EhMOWBU1oRl7eTlt2uFDYzOJJrp7UH0rhC9OLMv+lB
 rZobnwntAewtnBSBlcxCiBlxGIZeu/K1rBo7PCt0hg3D1GKjhsSuAkWSqSAbLHlkQPSkUf3JG7g
 7tJXsWgqftOuiBAN7Faqq1jEz4RUKt0XMoSRQC/Nw5Mp0ZFYRoT5pp3G3r84NL8VivEF4/eHj6a
 mPTbf4IIKkKX1ozgPy2CsZw8cvl/AT9TlEPM6WnZJaDLvsZ/eZabT75mXrQxNmtwMJzRQztlqOl
 qkkxRmjXfYFO+beifynE8v+QoaO5tl8PBbcvr9Dpz88intME3MXX+rb5agmSavd5Mu/vkhoSxLW
 5QgEWeb+9duPnJwsGe4e1MCFxaVoRjxKL9gaqnJoCrC3UOzvFuELvIKU=
X-Received: by 2002:a05:622a:2b43:b0:560:8740:3999 with SMTP id
 d75a77b69052e-5608f45de50mr42733261cf.25.1797951329879; 
 Tue, 22 Dec 2026 06:55:29 -0800 (PST)
X-Received: by 2002:a05:622a:2b43:b0:560:8740:3999 with SMTP id
 d75a77b69052e-5608f45de50mr42732981cf.25.1797951329493; 
 Tue, 22 Dec 2026 06:55:29 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a66c3c0sm95050001cf.21.2026.12.22.06.55.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:55:29 -0800 (PST)
Date: Tue, 22 Dec 2026 09:55:28 -0500
From: Peter Xu <peterx@redhat.com>
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 2/5] tests/migration-stress: Cleanups to stress.c
Message-ID: <ayqPYMWOKYsulyFl@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126214704.3108327-1-farosas@suse.de>
 <20261126214704.3108327-3-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126214704.3108327-3-farosas@suse.de>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 06:47:01PM -0300, Fabiano Rosas wrote:
> - brackets in all branches
> - use snake_case
> - inverted christmas tree variable declaration
> - fix coding style of comments
> - use a 'for' in the infinite loop (easier to read)
> - tweaks to comments
> - increment n_mb inline
> 
> Signed-off-by: Fabiano Rosas <farosas@suse.de>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

