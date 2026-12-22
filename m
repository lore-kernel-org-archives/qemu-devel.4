Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACC7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfZmcNa0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sQYem9VF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3nl-0001Qg-0J; Tue, 22 Dec 2026 12:37:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg3nj-0001QR-C1
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:37:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg3nh-0000ro-GI
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:37:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797961043;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=BGNcE7WuUjnSm0RjqTPuqJVGQ6FbvfwxOhBGRhOJTVo=;
 b=IfZmcNa0X2ZtLzF2dQw45Sqf6n7o0J6zXLnSq0/RWxraxSIS8yKrfKFs7CpP0RqlzRQfQZ
 VOPg4nbSMbZZq6xtOfisFOvtiBkATsKIgtLuG35N3+5rWawVNO5IQusokMwfSVbpCpnJl6
 OUm9Bt8vdH8DxmL00A1cKBf4wXiLmQQ=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-6YM9iaQqPaydCTLzmV0Rdw-1; Tue, 22 Dec 2026 17:37:20 +0000
X-MC-Unique: 6YM9iaQqPaydCTLzmV0Rdw-1
X-Mimecast-MFC-AGG-ID: 6YM9iaQqPaydCTLzmV0Rdw_1797961040
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-953c4593a2dso6710885a.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797961040; x=1798565840; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BGNcE7WuUjnSm0RjqTPuqJVGQ6FbvfwxOhBGRhOJTVo=;
 b=sQYem9VFlD98Ox6bGLYKboP93m94GVWDssogMYgNs+Z2UlSobBYYYrENgxc6j1/1cz
 OdRX6ONZ+ZQwl093+Ij4VTJiUhPRJhPmu56grn0cbE5tJcbxgRi/NZYBMrngvagdLuwq
 hyyVgzFQMV3MZAIIi/SpgQ6yAK6x0LorQ5m6Kynfexv5ZFfR5sy2Qb0IIPtHPGemItb5
 FHoVuxPjVZY4VDpXB9GvgGybZCKHi+HO+FYQ9cN7+UVUEujCjfGfjWa3qZDBYS0PS24Z
 p2fJNy1zLSQuaG1AGUajSfIurfWOs6Vofo59YR/3bga/kyN7Kbgiijggqn9UD4fd2EXI
 EhyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961040; x=1798565840;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BGNcE7WuUjnSm0RjqTPuqJVGQ6FbvfwxOhBGRhOJTVo=;
 b=G9m1b3UWDgKtWQsoj+OGt4Q/OWC6o+Vx2jZ8EPg7fMocJb1RuTdfVFZt06KpD33Lg8
 rGue0vKhiPx0Qo7v324EzqoFWylDag56/iEd0iNbNaxkxlhIRW6OEm2eICkEtUpP0b3S
 +RrCqRVFzc5si2NGmcjfzoW4Mep60Cc3bmXTP0L4hh7pSfloSXuQbHU51PMlcS6C2FwI
 af84PfSnt1DlzmTRSEW1LdznBZnpH36GOyBWY82Zhu+a+iHuViw/JG2xjtKqkoAU2Dpg
 pPSNUYlWkwhO7bY+9sKV7O1fgTGBWxgPH+GyHP9jASVBnOjxMebB9I9cUwzP9Nzl0ucN
 pa1Q==
X-Gm-Message-State: AB4q+uE6XsKACSCx8noe2HL4Efx73MnrKycJB0JJla8uicgCVQcnh9c3
 3//Ff2CZdzUewlX7r8FjRT0icWTHYc7WKSKQPG5qOYcZWYgVu+LUwfVtYMLU6/JwHtRGGxwmo3X
 Zaxe6V2KpuZbI/ghoLlTckrELTwp3j0qO/v87sS8mY5APzipQE5SXUoMZ
X-Gm-Gg: AZFdTZcTHYzc/TTjqtx7uD06P0nAy9JiHa1I/Xp5JJIprDG+NqD4+kvvKDkskkX8EPY
 Z6I2V6HOQwjVfKN16hs/6wCEFXcHJ8GOLqyKs6y1B5Ugrk73tC1H0jMIQv0F3MY5viMhoQqG6P6
 7i+GgEnhyK0Bb0b/rQAgF4Yx2kIrqNUK/KNweaZURGRqfWEna/pZjgcIyo0BX2f9+rwvIuipbx/
 53wgLbEw07F5jGxLSwrpCKJ0Vx9QpO7eI49NE9OGiKe1ZI+kp901ZQs6+uSnyIaASAfM3/lfYjT
 KhyRw7qbZ6q3IP2JT5iZ5vxoRW60IO+NXAlxps7HSHyDSheixQCm3wAzR2HBQwdF8oi7EVGBxcA
 pQ6v8YrlDNBqbvVCfR/EM0MwASvLY5rKnOFIHgIK8YT2I1+/GfBFt3ow=
X-Received: by 2002:a05:620a:4:b0:94c:1c17:d6a7 with SMTP id
 af79cd13be357-9562c6cf074mr389646185a.69.1797961039896; 
 Tue, 22 Dec 2026 09:37:19 -0800 (PST)
X-Received: by 2002:a05:620a:4:b0:94c:1c17:d6a7 with SMTP id
 af79cd13be357-9562c6cf074mr389639985a.69.1797961039167; 
 Tue, 22 Dec 2026 09:37:19 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df42d52bsm846337485a.19.2026.12.22.09.37.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:37:18 -0800 (PST)
Date: Tue, 22 Dec 2026 12:37:17 -0500
From: Peter Xu <peterx@redhat.com>
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH 4/5] tests/qtest/migration: Adapt wait_for_serial routine
 for stress.c
Message-ID: <ayq1TfmAdLvU68KV@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126214704.3108327-1-farosas@suse.de>
 <20261126214704.3108327-5-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126214704.3108327-5-farosas@suse.de>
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

On Thu, Nov 26, 2026 at 06:47:03PM -0300, Fabiano Rosas wrote:
> The wait_for_serial routine currently only supports matching against
> the A-B workload, i.e. it only accepts the 'A' character and the 'B'
> character.
> 
> In preparation for adding tests/migration-stress/stress.c as an
> alternative guest workload for migration-test, change
> wait_for_serial() to check for the strings produced by stress.c. Also
> check for output from a Linux kernel such as panics and allow running
> without 'quiet', for debugging.
> 
> No change intended for the default workload.
> 
> Signed-off-by: Fabiano Rosas <farosas@suse.de>
> ---
>  tests/qtest/migration/framework.c | 90 +++++++++++++++++++++++--------
>  1 file changed, 69 insertions(+), 21 deletions(-)
> 
> diff --git a/tests/qtest/migration/framework.c b/tests/qtest/migration/framework.c
> index a081c8e7bb9..3bfa59a0fd5 100644
> --- a/tests/qtest/migration/framework.c
> +++ b/tests/qtest/migration/framework.c
> @@ -41,38 +41,86 @@ static QTestMigrationState dst_state;
>  static char *tmpfs;
>  
>  /*
> - * Wait for some output in the serial output file,
> - * we get an 'A' followed by an endless string of 'B's
> - * but on the destination we won't have the A (unless we enabled suspend/resume)
> + * Wait for some output in the serial output file, we get a so called
> + * "A" pattern followed by a endless string of the so called "B"
> + * pattern. On the destination we won't have the A (unless we enabled
> + * suspend/resume). Depending on the guest code being used, the
> + * patterns are different:
> + *
> + * For bootfile.c:
> + * A='A'
> + * B='B'
> + *
> + * For stress.c:
> + * A="/init (<tid>): INFO: RAM # GiB across # CPUs"
> + * B="/init (<tid>): INFO: #ms copied # GB in #ms"
>   */
>  void wait_for_serial(const char *side)
>  {
>      g_autofree char *serialpath = g_strdup_printf("%s/%s", tmpfs, side);
>      FILE *serialfile = fopen(serialpath, "r");
> +    char buf[128];
> +    int i = 0;
> +    const char *a_b[] = { "AB", "ABB", "ABBB", "B", "BB", "BBB", "BBBB" };

This smells flaky.  If we want to land the kernel support, I think we
should have something either from the test struct or globally to decide
what is the guest load used (better enum, rather than bootpath==NULL
checks).  Then here we can implement different wait_for_serial() for them,
making sure the old AB protocol as good as before.

> +    const char *stress[] = { "/init (", ": INFO: RAM" };
> +    const char *skip[] = { "[", "]" };
> +    const char *bad[] = { "panic+", "Code:", "BUG:" };
>  
> -    do {
> -        int readvalue = fgetc(serialfile);
> +    for (;;) {
>  
> -        switch (readvalue) {
> -        case 'A':
> -            /* Fine */
> -            break;
> +        if (!fgets(buf, 128, serialfile)) {
> +            int c = fgetc(serialfile);
>  
> -        case 'B':
> -            /* It's alive! */
> -            fclose(serialfile);
> -            return;
> +            if (c == EOF) {
> +                usleep(1000);
> +                fseek(serialfile, 0, SEEK_SET);
> +                continue;
> +            }
> +        }
> +
> +        /* look for the main patterns */
> +        i = 0;
> +        while (i < ARRAY_SIZE(a_b)) {
> +            if (g_str_equal(buf, a_b[i++])) {
> +                goto found;
> +            }
> +        }
> +
> +        i = 0;
> +        while (i < ARRAY_SIZE(stress)) {
> +            if (strstr(buf, stress[i++])) {
> +                goto found;
> +            }
> +        }
>  
> -        case EOF:
> -            fseek(serialfile, 0, SEEK_SET);
> -            usleep(1000);
> -            break;
> +        /*
> +         * Look for the stress.c patterns: dmesg lines when 'quiet' is
> +         * not used in the kernel cmdline or kernel panic messages.
> +         */
>  
> -        default:
> -            fprintf(stderr, "Unexpected %d on %s serial\n", readvalue, side);
> -            g_assert_not_reached();
> +        i = 0;
> +        while (i < ARRAY_SIZE(bad)) {
> +            if (strstr(buf, bad[i++])) {
> +                goto err;
> +            }
>          }
> -    } while (true);
> +
> +        i = 0;
> +        while (i < ARRAY_SIZE(skip)) {
> +            if (strstr(buf, skip[i++])) {
> +                break;
> +            }
> +        }
> +        usleep(1000);
> +    }
> +
> +err:
> +    fprintf(stderr, "Unexpected string on %s: %s\n", side, buf);
> +    fclose(serialfile);
> +    g_assert_not_reached();
> +
> +found:
> +    fclose(serialfile);
>  }
>  
>  static void cleanup(const char *filename)
> -- 
> 2.53.0
> 

-- 
Peter Xu

