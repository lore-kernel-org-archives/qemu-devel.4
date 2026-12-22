Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC7F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B0jgc1ds;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qqOtvNAx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg60Y-0001kQ-ID; Tue, 22 Dec 2026 14:58:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg60R-0001jx-07
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:58:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg60P-0000q9-1C
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:58:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797969520;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=S1EXQXLGCSR9zJcs2kyIb44WlWBal7XaaB4wCgxc4vQ=;
 b=B0jgc1dsu2fkf8WT2rvv3M23rO2C5Zig+HiP1/MalWzReIplDjQDdb8KJrJY23rW9iHRZR
 0zsF2VpW3W5KwHxli6kx5z1h6Nk8YSVamRVJ6suvbfOfv+FKoAadjNWVgutZNPBmXj1nKQ
 y0s3T/dslhxhrdv1zkDZasKdp7ccGO0=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-256-tTMnCpt8M5SToaNagqz2gg-1; Tue, 22 Dec 2026 19:58:37 +0000
X-MC-Unique: tTMnCpt8M5SToaNagqz2gg-1
X-Mimecast-MFC-AGG-ID: tTMnCpt8M5SToaNagqz2gg_1797969517
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b0b5cdadfso244005285a.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 11:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797969517; x=1798574317; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S1EXQXLGCSR9zJcs2kyIb44WlWBal7XaaB4wCgxc4vQ=;
 b=qqOtvNAxheDU+YNXWL5lDa0VpnsFX/lDBijP/Y047L57KPHjkwkRmTohYmmfcMZMjZ
 2AuHPXNa0kNo+OeWwpm8Elv1ZGJUog4v0Ghl9jTzKsYkT1LIwqc54D/s4HyrCdcpvEC0
 jo6reoM7kK+zjVpD+CQiQeoSqlMqhqqGyYB+OQLawr+uxjEdzPG6EEW5RJkEK/VFPCfB
 zl03QvwScX0y0tXanWBkeO5dd0O3kJeHC90BeZgjgGbsiILvMzswr6RwZMgijIu2p2zW
 KSIGUoQqYSnSI+1PzhKC0QNMS5OVmVpwEYuJl1/QSU3dEaniOqfoxfOsHzOi2LxE809P
 FUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969517; x=1798574317;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S1EXQXLGCSR9zJcs2kyIb44WlWBal7XaaB4wCgxc4vQ=;
 b=H18FhQUyQCoHrbIU5f3yNjd3P9hoCNFY28gmh1rgGulJDoNNyTJCIlUWJ5n+1jaSKc
 iXqHCC1PENiMxwI1/+DfZsJUfqyZwH1TlsWd1jhjNnoydO67beWWydPoIg2ZqgBzwl3v
 8e1OMMbHCeSPfbtdDe7MXepD9MAQEOAZyeB52znxrDyTIIRqH+8BPOSlCblkhS3MTIOI
 xXLgBFTusj5yorN14H6w7f+1mifyPc1CYs4pX3OPqBAgC9dXsRF+BPTwTt1NSp4oDLe1
 iFs+aLJ4IM0LfuOxsY4rFsqAV8xx1s0mF9YMifhXhyjjverp5ItfzGJ9mTk7bETMZ3pa
 EZIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFrbPXUn+/O7KVfVw96fJk1vvWWA7aFaJmipZLwJoSqKi9Qf+auq0hsyff6vZTlfiUOFq/XHF1pKhHN@nongnu.org
X-Gm-Message-State: AB4q+uE95T6CGe3Q7GoAodza4gd1BGbMhgPpSCt+OAyAApTFteSnoIsD
 7Wr/fWXKWpzCDJQW53y7jEr+Vnr/FpmRSRjvdUlJOZyAPW8kmPZhg8Vbqa1FogDFr4Z5/3NPdXy
 8Axelje/IoieRYZP2w7KbmtI389nCJpOJ6FnZfAYfN9cGzCnqPuJuasG0
X-Gm-Gg: AZFdTZeS5/+azI1X7gC/tmH2rJpbS79WjM/3gfdbk2OUxQRrNzs8NXMVRuAUV0mmBOo
 sSxJ6C2FRSYx9lQnuP95XGYgETyw79+/wy6hqnqHAzne/C/F7NGsI2rZswAXOVB/jvK4j8aZxcZ
 aEficth98s7EwjnHPnBCWfcQvRLI0ye36LQj/rO86p4G0T0cZaDAMTNddw8oqXMC1heG0U1VIRl
 KKJqcdhTkNRRSjjnlvSy2YJ9+qGNyjtgN+RqJeP/aJWNCqSmX6pnhodycCpNOUh5dNwz70l/MxA
 bQ5YocyXUSgzsTJOasGD2ruG0avE0g5aIuy6WkDj19JhGUqwAQtmtwbbEBT5eeXCqB3+PEoFwwt
 U8Ad7Q7cqtV8fV03bxgszjLiqkgMjHJuARsSQnVgNPiASt1o1jwimfp0=
X-Received: by 2002:a05:620a:4103:b0:93e:6e6a:b686 with SMTP id
 af79cd13be357-955a2640828mr784490985a.29.1797969516911; 
 Tue, 22 Dec 2026 11:58:36 -0800 (PST)
X-Received: by 2002:a05:620a:4103:b0:93e:6e6a:b686 with SMTP id
 af79cd13be357-955a2640828mr784486785a.29.1797969516184; 
 Tue, 22 Dec 2026 11:58:36 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9527177d31bsm813368485a.9.2026.12.22.11.58.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:58:35 -0800 (PST)
Date: Tue, 22 Dec 2026 14:58:34 -0500
From: Peter Xu <peterx@redhat.com>
To: Fabiano Rosas <farosas@suse.de>
Cc: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Subject: Re: [PATCH 0/5] migration-test: Support running a real kernel
Message-ID: <ayrWavWeX1uNLErF@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126214704.3108327-1-farosas@suse.de>
 <awmJYLLhnMxlWhQP@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <awmNKb0WevtA0L_L@redhat.com>
 <awmbT3VAyPdCYkdO@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <87cxrqqe5f.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <87cxrqqe5f.fsf@suse.de>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 04:15:40PM -0300, Fabiano Rosas wrote:
> We could have avoided putting ourselves in this situation if we had
> agreed upfront on what the plan would be. We had 3 or 4 useless tests in
> avocado that could have just been dropped back then and now we'd have
> only one test-suite for migration functional testing. People insisted
> anyway and now: ooops, duplicated effort! =)
> 
> Unfortunately, I get the short end of the stick because instead of
> implementing some custom solution downstream I decided to use the
> upstream code for my testing.
> 
> Do we want to centralize on the python code? Let's decide one way or
> another. I promise I won't complain after the fact.
> 
> - We could freeze migration-test.c now and declare new tests go to
>   either qos, functional or unit only.
> 
> - Or keep migration-test.c as a suite for testing subsystem core
>   features only (the various capabilities, dirty tracking, etc.) and
>   unless a new feature comes up, tests go in functional/.
> 
> - Or something else...

I am thinking the 3rd, which is to allow qtest run all kinds of tests..

The problem with functional test is it's still slower and it's almost no
tests there when comparing to qtest.

Qtest should have provided most functions, except a few missing e.g. I
don't know how we should maintain a kernel image if we need it (starting
from your series; we will want a minimal image around to fetch likely
together with custom initrd, which can still be either stress.c or
something we dynamically build), then python does have this asset thing
trying to cache images.  I'll need to study it a bit on how we can have a
replacement, but it looks still doable.

Then, say, we can think about migrating the NVMe test over to qtest.

I haven't settled the mind yet, so just some initial thoughts.

Meanwhile, we have a downstream test that I want to requesting people start
writting new tests to qtest already.

> 
> I'm about to start some work on vmstate-static-checker.py now that
> Pierrick provided us with the infra to build every QEMU version in a
> container, so it's an opportune time.
> 
> Don't forget that once the AI gates fully open we'll probably get a
> flood of new tests, it would be good to have a single message.

Yes, let's figure it out.

-- 
Peter Xu

