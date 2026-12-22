Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E50606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fo+6vI8j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NgO/LZLl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1D5-0001hB-J7; Tue, 22 Dec 2026 09:51:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg1D1-0001gL-0R
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:51:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg1Cy-0005xH-Bm
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:51:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797951078;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ugEEarBPp/B6bgtgXrfAlFeC8/KQEZydqsVkHM3Q43A=;
 b=fo+6vI8j6r3Oomsf+qwGsu87Z1+5zNmLEN276/nmKJQfNrEh9xBtocwrYnnsaBLM9hCUtX
 u6kFRJaK+sPUrzuxlQVnN0WoefGVlc9ip23MduPuV0B+Lltqof3bhp+MnmIj0CnZMw5G6u
 E88iT2j7Inr7/8De6INDfYVJmUAEsJg=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-u1PlH9yEO7ybG3lvfWY9gw-1; Tue, 22 Dec 2026 14:51:16 +0000
X-MC-Unique: u1PlH9yEO7ybG3lvfWY9gw-1
X-Mimecast-MFC-AGG-ID: u1PlH9yEO7ybG3lvfWY9gw_1797951076
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9264e1e1959so1840396d6.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 06:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797951076; x=1798555876; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ugEEarBPp/B6bgtgXrfAlFeC8/KQEZydqsVkHM3Q43A=;
 b=NgO/LZLl7S+6X1F/jmlYmZbN5FR3v3haLuyG4SR9lQOsicE/F5TZIiZTmlHFozF/w3
 6XaeXyNs/kzwMqD2Re8GZwzRlP2ROQpT4a2xl6cnOikj2Nixhwhca09Ix5k6mxu4i3ew
 eGp1moPqhNCTfrhBc/uND30Ep8f9/IdviPgG1p9HaEuaTF777Ug1hFTPJPhaY0qnOGuu
 KpBfgiGGpt9s+V2qi+6P3nWEQeWyd78FrAbeMbvSZsYNvzPrlI1FGbt5r7QnToHTKrsG
 lK9wpFci0pvouaRirqBYb6HPRfiTvTVIGXJuiUwfz8hRa0T2DbRaFClTqPrNFUfkC8oa
 jOdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951076; x=1798555876;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ugEEarBPp/B6bgtgXrfAlFeC8/KQEZydqsVkHM3Q43A=;
 b=ZlNZVmJM81Cvaaevp6x14URm9QyuX+F2OOp/8rxdHUvpIyQiTEjZo/F/n2TivGoNPZ
 069UT6YpGm8Iwozgpoke3W0aOPzu6kEzSIlei4al79t5RjEhI1ph8/YyNl4xOSiCvoOa
 MAu5JtRI/HVz5+Q9E/aI3VnWnYwrwc0IfCd3wiqunECVLZVKUyQJGmPWXES7TFZwIMBU
 Bitn51sgTLKqvBcbCayeSBws+RUt/NG7BCpoXNHDDw4uXPgl6r05KholIibPqkOjJisK
 V1ZkM0JXhkMAS4mPWsy49LSCKQnX5ZDAbZ/VSXV+onff7c1j6ZOfs3nGtBUWx02X+b0d
 IGtA==
X-Gm-Message-State: AB4q+uEXeA+FmN2uxIHmF2ponIMXOfoobO8bjCVpE7yr0zPZ4nZO3A/J
 P+yEOzs4jQEz2AiCwVvpY/djz4S1U0Klq3X1nKQGQeQueh8LCKmLxnefXbuGwqLhOyXnn+Nmi4c
 D4eSSAjgXKdergiSxVwCN07NnXOfuqSkramhm85QQ8RKLmXkbGAJsBPTz
X-Gm-Gg: AZFdTZcE5jqqhUh0xf3xdetyQJQWYkIpDtK55f0bqWSY+SH/XKaEfeX51l+DKWpb7oT
 T9jk1+5cd6jHfYNPdI+YZ3zQ4ZmN6RhjbsFo9fgqCfVzprA0En4Z1z/4Wj8qyOsuOB7zGMGVUFf
 JCy/dfTJ0341e2TJxpUc4VDEvIVUm0eX3VEqhmWWvn+9TXAfRef1z2f9Br+EXG+EwEAjtfOAD6R
 iIhmZ7YSaRyMHWYo4PgqqSE44bvtQSH8/I1tqeGr+MwHJDUjNX3DMcZXUfhP4lChX+WuUfwf60m
 +NaclSIKkOwNJ6gMiXSrrXF7U2aaDLds3/Y3XH1n5rGlY3Yh7xNG8ZR9aif+1Q39O2GoByiWO+Q
 cMwWjqOa5wEVdalVf0a5T03YZw4fBJX8AXCVmpSy4l74LhRZc5Z7XSzo=
X-Received: by 2002:a05:6214:2421:b0:922:16d9:d350 with SMTP id
 6a1803df08f44-9249fd1e246mr45924116d6.51.1797951075669; 
 Tue, 22 Dec 2026 06:51:15 -0800 (PST)
X-Received: by 2002:a05:6214:2421:b0:922:16d9:d350 with SMTP id
 6a1803df08f44-9249fd1e246mr45923566d6.51.1797951075028; 
 Tue, 22 Dec 2026 06:51:15 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef2206bsm82368376d6.22.2026.12.22.06.51.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:51:14 -0800 (PST)
Date: Tue, 22 Dec 2026 09:51:12 -0500
From: Peter Xu <peterx@redhat.com>
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 1/5] tests/migration-stress: Fix stress.c loop
Message-ID: <ayqOYMx9LoBLSFW9@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126214704.3108327-1-farosas@suse.de>
 <20261126214704.3108327-2-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126214704.3108327-2-farosas@suse.de>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 06:47:00PM -0300, Fabiano Rosas wrote:
> The stress.c loop is touching memory out of bounds. The inner loop
> variable 'k' is lagging 8 bytes behind the pointers doing the actual
> XOR operation:
> 
>   for (j = 0; j < pagesPerMB; j++) {
>       dataptr = data;
>       for (k = 0; k < RAM_PAGE_SIZE; k += sizeof(long long)) {
>           ramptr += sizeof(long long);
>           dataptr += sizeof(long long);
>           *(unsigned long long *)ramptr ^= *(unsigned long long *)dataptr;
>       }
>   }
> 
> I ran into this while tweaking the amount of memory necessary for
> running the VM with the stress initrd.

What did you ran into?  It seems like the xor can happen at ending of the
memory boundary, which means corrupting the few bytes right after end of
ramptr when at the last page only.  But not sure if that's what is being
discussed.

> 
> Rewrite the loop without manual pointer arithmetic, use more easily
> identifiable patterns and isolate it in an inlined function.
> 
> Signed-off-by: Fabiano Rosas <farosas@suse.de>
> ---
>  tests/migration-stress/stress.c | 39 ++++++++++++++++++++-------------
>  1 file changed, 24 insertions(+), 15 deletions(-)
> 
> diff --git a/tests/migration-stress/stress.c b/tests/migration-stress/stress.c
> index 88acf8dc257..44db4bef8f0 100644
> --- a/tests/migration-stress/stress.c
> +++ b/tests/migration-stress/stress.c
> @@ -156,14 +156,31 @@ static unsigned long long now(void)
>      return (tv.tv_sec * 1000ull) + (tv.tv_usec / 1000ull);
>  }
>  
> +static inline void xor_1M(void *ram_start, void *data_page)
> +{
> +    unsigned long long *addr, *data;
> +    int i, j, pages_per_mb = RAM_PAGE_SIZE >> 4;

Assuming it's always 4K?  Why not keep the old?

> +    int n = RAM_PAGE_SIZE / sizeof(unsigned long long);
> +
> +    addr = ram_start;
> +
> +    for (i = 0; i < pages_per_mb; i++) {
> +        data = data_page;
> +        j = n;
> +
> +        while (j--) {
> +            *addr ^= *data;
> +            addr++;
> +            data++;
> +        }
> +    }
> +}
> +
>  static void stressone(unsigned long long ramsizeMB)
>  {
> -    size_t pagesPerMB = 1024 * 1024 / RAM_PAGE_SIZE;
>      g_autofree char *ram = g_malloc(ramsizeMB * 1024 * 1024);
> -    char *ramptr;
> -    size_t i, j, k;
> +    size_t i;
>      g_autofree char *data = g_malloc(RAM_PAGE_SIZE);
> -    char *dataptr;
>      size_t nMB = 0;
>      unsigned long long before, after;
>  
> @@ -181,17 +198,9 @@ static void stressone(unsigned long long ramsizeMB)
>      before = now();
>  
>      while (1) {
> -
> -        ramptr = ram;
> -        for (i = 0; i < ramsizeMB; i++, nMB++) {
> -            for (j = 0; j < pagesPerMB; j++) {
> -                dataptr = data;
> -                for (k = 0; k < RAM_PAGE_SIZE; k += sizeof(long long)) {
> -                    ramptr += sizeof(long long);
> -                    dataptr += sizeof(long long);
> -                    *(unsigned long long *)ramptr ^= *(unsigned long long *)dataptr;
> -                }
> -            }
> +        for (i = 0; i < ramsizeMB; i++) {
> +            xor_1M(ram, data);

May need to pass in ram + nMB*1MB or it only touches the 1st chunk?

Personally I think the old code is fine, but maybe we need to fix the xor
line to be upper the two "+="s or it's a bug?

> +            nMB++;
>  
>              if (nMB == 1024) {
>                  after = now();
> -- 
> 2.53.0
> 

-- 
Peter Xu

