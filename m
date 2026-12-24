Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A8B606A33E
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 20:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MlCOhcrZ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jW5Ytg1H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgpem-00011N-MO; Thu, 24 Dec 2026 15:43:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgpee-000110-3c
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 15:43:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgpec-0006wx-4y
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 15:43:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798144992;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wvkyACyBZWRZdWRy2j6OSX4oddFYUCjf1UKX9ze0/Z4=;
 b=MlCOhcrZISXchLdr1k0j7H6rN/ilBdARMZSEBZAzjNyctt9gNt6BbGecJNMQ6eHI1IdpW+
 6WPhsWtissBXRYJRSMCJIkwy0a/RWeFpgXbElFpchcn+JzBMTo+pY7Zwcn6pOhRFJ1vrSd
 csx7jPWGAxNkAkDhCKf2cjqHWVJnEDQ=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-120-GO_wnjLyN5GbvvLRHSTSBw-1; Thu, 24 Dec 2026 20:43:10 +0000
X-MC-Unique: GO_wnjLyN5GbvvLRHSTSBw-1
X-Mimecast-MFC-AGG-ID: GO_wnjLyN5GbvvLRHSTSBw_1798144990
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94c91069873so592014485a.2
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798144990; x=1798749790; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wvkyACyBZWRZdWRy2j6OSX4oddFYUCjf1UKX9ze0/Z4=;
 b=jW5Ytg1H/PtkJqWJQD4fgAAHrj+elnx88LdPiTXpivfdaNrHUK7FuPamgrdcMJp5cT
 KGf/Z9PZHS0xITgJdttfOW3idJBVd7yLdlWBszcIVi2dEjmx4zKUqDhw8q3ALICcwPYH
 nOcoREKR7TtbEIsu/VbfDWiIPr9qpUAoDlK7z0GvB4NGLDysW7alMYQOEgLV/xmKIQTW
 pIXG/ghPvYFk8KQd4egiHbMJcZdnktlo5OtE2F02ShJN5AZp4XFoS1JHxLpoRxxMtunR
 Z8CHbACiRskEkIqUT93LevabjFxJ890EbXcADXkN2qcRfnWXOeiDYbzm08oz1vCysK7O
 +Rkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798144990; x=1798749790;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wvkyACyBZWRZdWRy2j6OSX4oddFYUCjf1UKX9ze0/Z4=;
 b=CwrRqyDMMsjeRIBp9tOgaz5j5O/gVsjiXmN5ccVmR2YhNOa2Hnb3GsZzNGzI5GaGu6
 ajVQ3QWyGUv1ex63TNWC3K/N3bAwq0JsbhXVIC9FcYE+XCEngm1h+LmncbjG7Y1rwyUq
 ZiD3UK4MQ5OA8UO+C2LWN34jdBtmNsTibcr8Pruu+U41mBkHVphlx+AAif4Jlz+T5v4r
 6ynfuOlfidmXGFfZynxBc3vO7qR7Sv8RtGtW2PPqwjHJnzf3pI5TJLcT4fAfn03udLVV
 +6o2mwd/LAZ64EzQfHNxEd2vb8meqVpdzToeUJ4iOs0nGx2EfRkJIe6uFTD/TSjXKTHC
 GFvg==
X-Forwarded-Encrypted: i=1;
 AL+hErGGs8S3UUIn4winl2SsaahNAPtq1KGtgHLKBRHKuxokZUIg+/A0SCICJJlkmr9yJnJBnpEd4dQXeVfF@nongnu.org
X-Gm-Message-State: AB4q+uHSPU6YareHYTnar/FKEZuR5BvVeADPWdVgvfGWGfN3qtKGV0R9
 rw1C9X7r4CoUCxHwzpdji8xYRhfQ6TZg8qBHPN/86jKy8TTT/UDslCBTDRa1ajwrPqfXe5rNNZi
 uCWSqBMaqX6fcwWvbFqaQ+AkGKjXueNyiCiyfnmr2ZsoZNV2mTlJNC1fG
X-Gm-Gg: AZFdTZcya9JkeETELMDzOjRAczVTKYZMU6rZaAWfojFhRgE2+5qd7Eofmac+Y5tuLqk
 QOAasbrZc9oVB68sbrKOk0zi86XEUK6isXz8+0JXqdwkZpZpwaREl+q5N/DbYQLTbXIzWQaboTK
 2sW+KOb4d88S4wGC8KmWEdKW3bAO/MIbb/YhY4HfQ0yRGF6kAsiSltD+AOODR03Sht0S56cbHDp
 TlBcMxJZe8J5rxlRiefq0nxe8pTkqIAReJXt7trefj4NixcEcAWD/KpuPG8uBod6DkowSZ+UC4R
 OZTqMPdf2xzT9Y3WdWOfFogjjGcW7yfkF7NUyAogSdC49CBdB9MX5dxXlPawWFNo5aqj/oMLR3Q
 wSinuwbKMN11g7w2TZAjUwFj8RMahRgi5BkaLMEzCf5F/MiaWlf8hTqw=
X-Received: by 2002:a05:620a:a886:10b0:951:ff81:1d88 with SMTP id
 af79cd13be357-9562d278f36mr1253200585a.68.1798144989786; 
 Thu, 24 Dec 2026 12:43:09 -0800 (PST)
X-Received: by 2002:a05:620a:a886:10b0:951:ff81:1d88 with SMTP id
 af79cd13be357-9562d278f36mr1253197685a.68.1798144989255; 
 Thu, 24 Dec 2026 12:43:09 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95409e1bb06sm1053060585a.36.2026.12.24.12.43.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 12:43:08 -0800 (PST)
Date: Thu, 24 Dec 2026 15:43:07 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org,
 david@kernel.org, imammedo@redhat.com, maciej.szmigiero@oracle.com,
 mark.kanda@oracle.com, bchaney@akamai.com,
 pierrick.bouvier@oss.qualcomm.com, alex@shazbot.org, clg@redhat.com,
 yi.l.liu@intel.com, eric.auger@redhat.com, zhenzhong.duan@intel.com,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 armbru@redhat.com, eblake@redhat.com
Subject: Re: [PATCH 00/21] migration/cpr: introduce cpr-luo mode to support
 KHO/LUO
Message-ID: <ay2D23jZESzX5POs@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <95d4d77e-7b30-463e-96a1-6add4495e451@oracle.com>
 <875wxvs2na.fsf@suse.de>
 <avyqPuj7jz3QKM7K@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <fa74f48d-dfd2-4336-8ea2-a53d46004e72@oracle.com>
 <87se0yq9bw.fsf@suse.de>
 <8141310b-c6df-4e22-852d-12c765cc2a34@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <8141310b-c6df-4e22-852d-12c765cc2a34@oracle.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 02:47:40PM -0800, Dongli Zhang wrote:
> The emulator can be a daemon built from the QEMU source tree. QEMU talks to it
> over a Unix domain socket.

About tests..

Can we avoid introducing new code just to test it?  I saw kernel already
has this:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/tools/testing/selftests/liveupdate/vmtest.sh?h=v7.4

Can we do something like that?

For failure tests (e.g. migration completes but kexec didn't happen, or
something wrong during migration), IIUC we can still put into qtest (skip
if LUO not available).  The success test will need to be the complex one.

I think we'll need to somehow make QEMU visible to the L1 and then start a
TCG there, it doesn't need to do anything fancy in L2 so far, just to
migrate it via cpr-luo + kexec and see it success should work.

Would that be still doable without introducing complex testing infras?

Thanks,

-- 
Peter Xu

