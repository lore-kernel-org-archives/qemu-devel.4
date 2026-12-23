Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB40606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Actc1DYP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i54sASfe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgO3O-0005Oq-Ls; Wed, 23 Dec 2026 10:15:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgO3I-0005O4-MN
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:14:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgO3G-0004St-H8
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:14:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798038888;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ykYVnBFquJBqbmijP1o9TAygn0IUklX0lnNnILLQ/5U=;
 b=Actc1DYPD6vmJwoMxrJVrzjcoOaKYK3jjLV+zKJZO5GNazGvkguS28lT/lzxBEKlqDL2Si
 RiuoVUyTnDBHpQtpRdgJpD6MMJtEJD1m0A9dcvbVf0j863Zba343BYAddn44nqrJNbCvrc
 c8RATfuRWd9z0xQ6hfPHyu6rGtG5dV4=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-60-bYpHCMomN6S9d7q1CWY9LQ-1; Wed, 23 Dec 2026 15:14:46 +0000
X-MC-Unique: bYpHCMomN6S9d7q1CWY9LQ-1
X-Mimecast-MFC-AGG-ID: bYpHCMomN6S9d7q1CWY9LQ_1798038886
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-56077555d31so21853901cf.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798038886; x=1798643686; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ykYVnBFquJBqbmijP1o9TAygn0IUklX0lnNnILLQ/5U=;
 b=i54sASfee71Z1pAQ4hX3pu8i3A7NaFHgliAUApBGkTdR/+fr8IXVrxbVHYy+4qPydj
 PeKkTJtqiSsLZq3yC8RH3MoQCDpA9up12VTKdMT91rrEj0P5mYSIqgnicZKxBfPwtG+r
 bjoYb7dDGmQWp89dHNlmSJwuCtmPVj7Vl0mWoc4vZvb1BH6bRnm92X8XZj0yvwKCcLP4
 M3pzbHs4YEd1QVJEpnbVPdguQMqMYYbLY3jRQmQOHe2JS1huQxsGx9v6ukMwwXcGzjgV
 WgnavipwkFniOJN2kouOXbKyk4T/JeMhKg2xAcTmGMS+SrsdfR1sumZlJJ64l3aYmJ8L
 nDUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038886; x=1798643686;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ykYVnBFquJBqbmijP1o9TAygn0IUklX0lnNnILLQ/5U=;
 b=cQRs18UiT8Aysxr0nH+EbfXEQr250V76+gaXBm3wDzae+WAFHzTtOGp/ylr9ffT9Ak
 FDTvHHdQGjI1HB9xXPrmOo8h4XbHahMTT2y8JLsiE2ZDKJtGEYdzwQFAUy1fzXfMo3Qj
 RfMD4OUXBs1tvMEThzP/SVCFEUWfw1e/v0t52MibIZI0/92OGDFQQMCXQR8ynyAfnNVG
 i/F8lRotSxATwu8MrplgnonrtACKGEYUgwNIhV+3gcWGmQa7L8kWGlX3W49eXtuR8Fbh
 xTV5lv6Dl6ECCHWjkt3ueWzI3UlDZ5h/i4cHSfkPKg+spxW0TElJJIPluE3rjVrrOwRI
 /hVg==
X-Gm-Message-State: AB4q+uEWOGLGO0NMp9NO+Pavc4yZPQ8MMxMD0oMqtxErMI6mjDcp3Osq
 +LT9KMJ4eTt8B//haNb4Gqk5GweVQHvtyzApye9gifY8UfzsqWBs22IFfJ/vP8kxJUmnKpf7aIw
 qdyyT5xVaEs+YQwHv08hmEg7T7yYyYQr+n5Fby27sg72Y/Ig7/fCw5Pbj
X-Gm-Gg: AZFdTZf0Yfwz0AOBL8FaOROUGLXnD/Qmr6Q/Z39kgPizxr5H0HrQC/VnYAyIqNcTR+o
 DmfiuCCBwvtkmHjRlOu5MJ59TuoS7q76XtkbhTax5Vqtw/DD58XC+/5QPFjT5J7zSxuul+k6rdv
 eNCsxT9tz2rzX3Yy0g8U+50XbCJWZl/SXTZ4HBOnvt5qRU7+La3FfLwT9SZwhmFUh1rzXrxCU/2
 J7bOA5YROiXMJ2RPjLYOZMMUF7DYQyCYihcgzx/lgDBUEikzDo6yhCWqbUvqbDXWOUXt9qZCzSv
 LNDN5YS0+gUB2veoqD7CN/BGwcPv9wEMeHjqr/B8QOHbq10HcVncQ0Qu46B5tVkftX2V6za+am+
 gN+dq0WOfDbAL3ZvlVXP2GssBmf0M8JgkaUnv/pGvbdYm1v5Ftr/5BOA=
X-Received: by 2002:a05:622a:14cb:b0:560:4203:6a98 with SMTP id
 d75a77b69052e-5608f463206mr99457351cf.27.1798038885619; 
 Wed, 23 Dec 2026 07:14:45 -0800 (PST)
X-Received: by 2002:a05:622a:14cb:b0:560:4203:6a98 with SMTP id
 d75a77b69052e-5608f463206mr99456621cf.27.1798038885019; 
 Wed, 23 Dec 2026 07:14:45 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560a757ecdasm9604351cf.12.2026.12.23.07.14.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:14:44 -0800 (PST)
Date: Wed, 23 Dec 2026 10:14:42 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>,
 "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
Subject: Re: [PATCH 0/2] migration/multifd: fix a source crash when a file
 fails to open
Message-ID: <ayvlYvSxkQxjPcoK@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261222170820.986978-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222170820.986978-1-den@openvz.org>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 06:08:17PM +0100, Denis V. Lunev wrote:
> Saving a running VM to a file with multifd crashes the source QEMU if a
> multifd channel cannot open the file. The VM is lost instead of running on
> after a failed migration. We hit it when libvirt enabled direct-io but
> passed no descriptor opened with O_DIRECT.
> 
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: Fabiano Rosas <farosas@suse.de>
> Cc: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>
> 
> Denis V. Lunev (2):
>   migration/multifd: fix a source crash when a file fails to open
>   tests/qtest/migration: test a multifd channel setup failure
> 
>  migration/multifd-device-state.c   |  5 ++++
>  tests/qtest/migration/file-tests.c | 38 ++++++++++++++++++++++++++++++
>  2 files changed, 43 insertions(+)
> 
> 
> base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
> -- 
> 2.55.0
> 
> 

queued, thanks.

-- 
Peter Xu

