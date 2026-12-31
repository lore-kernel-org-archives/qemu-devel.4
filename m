Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1F6606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UamEcWlp;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ez9VydNx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjNAA-0007p4-Hm; Thu, 31 Dec 2026 15:54:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjNA8-0007o2-OL
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 15:54:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjNA6-0005SN-H9
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 15:54:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798750452;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=O0yuhJDnzQrJrdbu3gRZUC2Eiy4vE9qVAUDgIDtb06c=;
 b=UamEcWlpSFMnIL4Efh8NS5kH7lxkikHHIyPWld09r48JT4TPQyQTOwMMs2Neo/Pc1v5Ws7
 tkYA5c9cr3JqW0grc4Q+LxZ4t+Gr/VeS4SoIx2BamMQ3kIdVKscl96bvhDwm+Ovxt5AjVp
 86o8ERr971d+vZQFI2W1fIy033uzdEk=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-477-bTLs0pd0OGavYW5WQsXMWQ-1; Thu, 31 Dec 2026 20:54:09 +0000
X-MC-Unique: bTLs0pd0OGavYW5WQsXMWQ-1
X-Mimecast-MFC-AGG-ID: bTLs0pd0OGavYW5WQsXMWQ_1798750449
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95446817e16so1475568985a.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 12:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798750449; x=1799355249; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O0yuhJDnzQrJrdbu3gRZUC2Eiy4vE9qVAUDgIDtb06c=;
 b=Ez9VydNxFMpkHbMWaJqNaly81rOWXdPSgVd+EiuQHgNJRkVnititVcJKKHEAlntu2a
 al57uc2WZhn189rbayL5HjwfMu1weDILf8wpzZMGhUOXtiwElhYZFgP+CAz5jTWX65sW
 BHSWgQBJkb0Y7bPhmM+ahTF5nF9zVbiYiTYIoMx3LmiMloycXlRjm7i98iVvxCkOUKro
 epP+/3bNsmNoZJrfmOnLyKR8GnGMu3BQsz0g8PeZ0YrDHo4JRonTfkJda/rVhyuqC/0O
 SI3UHK6i3Dnu5+9njxrNmJYz0EeIBcnJgK/7jU6HYC0kWClkHVHgs9OeaY0zae9lVye0
 YwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798750449; x=1799355249;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O0yuhJDnzQrJrdbu3gRZUC2Eiy4vE9qVAUDgIDtb06c=;
 b=auANwmOtP10A45cyYA83/bSmcQ79LeDRW58rZLOoaRT7T8MOHSKcboVu4rwjBSPEZN
 hXhyoIwfYHO9ybwlxzc3d3sEhbhkFvmS9+uu4uroU6IV38Q+PKWKz5Sh1ywebyfjIXkg
 YqwjRMdjnrG7NxzAwC7i+UXbrU4fUTJrnNqgVoGZ2aCCXgRFjQKL1P5Tht5wi/zbrJT/
 H943XBbPgydd7cv/xB7J2/v8IzNBc3w3z3PIrmIs7DAtERy5m53SF31pl2pi4XfYjcJ2
 tMupdhr+i/zQRjqxgb//kybWfsdNHob+Gk1MykFe/2C6QVE5mwt1+cBgrUM/DFmZawNA
 aMHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMHYYbrOLbC2OypazIE5UR+FZbNmN5xLpO+seLVQJ5th2dXT0w75eFVio1Ujy0hC4oAKAwdzsINOLG@nongnu.org
X-Gm-Message-State: AB4q+uHqQ/ppWhem42t6ip8HueNgNtpZGUNRxZ549gd3mQcLjmumQGd8
 SHeoHRo1U0gdMxM3el1CZ/uduQYKiM661bbCZRd7lZCl/rV4xGZeLEHMCl8AHV8xnZ0y0pGPR7L
 tBY8yL/CnFqxwa47POL+JADlVc2Jtb+MPri2WJUz1wyzQaKyvTuNC9zQr
X-Gm-Gg: AZFdTZcTc6D5XQEVGmxNh8cO42CMiUKxh4SidTXldIjlrY1B/d2QeByGeBRs/pCCRnc
 Kw9BPxici6trmxL9MfOoZ6G3/zq0uk6fTG70rB5GE73FW+1malhYHy+hF8II0KyxQLnSDqTxaZG
 9pznXTeSjZPcVDrY86nQzKTQCRPnGYDR94dbKW8YwK5ecbovTCvKaCrxgtHzjKyhg4QxZc0oy7f
 WSBgZeXrIIc5P0KOkkvA3Le3QFne9O7xoi8JZneTFanFf+JEP2wONdLArO0ojNMQKcl/XsnWjeq
 zblIz0XOS/aYg2d8X4l59JIvXYd6AemiNqMDVogvo0wjyiFlPHWZQovLju+YMgj+Ok9rpwLrRtO
 LRjhB8gLFAsuIDgZ3iQIfMRULmMUlRTtxmwwj+uRSrCY5ESGrChB/rGA=
X-Received: by 2002:a05:620a:3712:b0:947:7857:bb73 with SMTP id
 af79cd13be357-9562c5d0ecbmr5725246985a.63.1798750448975; 
 Thu, 31 Dec 2026 12:54:08 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:947:7857:bb73 with SMTP id
 af79cd13be357-9562c5d0ecbmr5725244185a.63.1798750448413; 
 Thu, 31 Dec 2026 12:54:08 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df42d568sm2870631585a.23.2026.12.31.12.54.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:54:07 -0800 (PST)
Date: Thu, 31 Dec 2026 15:54:06 -0500
From: Peter Xu <peterx@redhat.com>
To: Eric Auger <eauger@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org,
 Juraj Marcin <jmarcin@redhat.com>, Gavin Shan <gshan@redhat.com>,
 Eric Auger <eric.auger@redhat.com>
Subject: Re: [PATCH for-12.0 v2 7/9] arm/machine: Convert cpu_post_load() to
 take Error**
Message-ID: <azbA7jxdjgB8YfVb@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126231631.3392756-1-peterx@redhat.com>
 <20261126231631.3392756-8-peterx@redhat.com>
 <87se0mquhh.fsf@suse.de>
 <awmR_TMQd9c8gxhd@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA-d2Das=U+da6W2j2RPR48zf4yxO2k8-SCdwDPMvF_C4w@mail.gmail.com>
 <64a1ab9c-e43e-43ba-970c-a9f201d82fc3@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <64a1ab9c-e43e-43ba-970c-a9f201d82fc3@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:00:53PM +0100, Eric Auger wrote:
> Hi!
> 
> On 11/27/26 3:44 PM, Peter Maydell wrote:
> > On Fri, 27 Nov 2026 at 14:23, Peter Xu <peterx@redhat.com> wrote:
> >>
> >> On Fri, Nov 27, 2026 at 10:22:50AM -0300, Fabiano Rosas wrote:
> >>> Peter Xu <peterx@redhat.com> writes:
> >>>
> >>>> Convert it to post_load_errp() version, so as to be able to report verbose
> >>>> errors when hit.
> >>>>
> >>>> A few things to mention:
> >>>>
> >>>> - The old "fail" count won't work with Error**, switch to fail and return
> >>>>   immediately, assuming we should stop migration immediately hitting the
> >>>>   1st error.
> >>>>
> >>>
> >>> You could keep the handle_cpreg* untouched and just create a new generic
> >>> Error when fail > 0 like you did for !kvm_arm_cpu_post_load() and
> >>> !write_list_to_cpustate(), no? That way we don't lose the reporting of
> >>> the other bugged registers.
> >>
> >> I can, but I thought it was good cleaning up those error_report()s.  I'll
> >> see if PeterM has any preference on that.
> > 
> > This is largely Eric's code (cc'd).
> 
> Thanks Peter for looping me in.
> 
> Yeah. About the history,  "the fail =" pattern  was pre-existing and I kept it in 
> dbfed8d80837 ("target/arm/machine: Fix detection of unknown incoming cpregs")
> 
> Then as Fabiano reported I intended to collect all failures and not stop on the first one. It would be nice to keep that I think because it helps in the failure diagnosis. 

Thanks for the input, Eric.  Since I still think it's an improvement to
keep Error**, I'll switch to a string to persist all errors.

-- 
Peter Xu

