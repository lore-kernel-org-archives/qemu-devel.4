Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598A1606A686
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 20:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A0uooJI+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ijvhHyxQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgpuV-0002yX-3V; Thu, 24 Dec 2026 15:59:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgpuU-0002yK-4X
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 15:59:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgpuS-00080N-A5
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 15:59:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798145975;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=smRVnkSwXl9wauwyvVL8Z6kscw4gnDL4/AbVNXT20WU=;
 b=A0uooJI+6fyM0jyXIFPfKX4SODctkmEeGWhHV2WTcWWdfOyhAgpaebYZokFZKO2zz2U/KZ
 Pxcdl4liWwKJXqrgcPVkp07EUgaI0cuE0qsukvFgxRGPvG1bzHmvCC6duJjJPq7AAYuJOE
 GUtrDZeYnkDAP2Mgnxyjrx15H9Lxo0U=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-79-zg_XjrOzMa6vw-bO1Ngahg-1; Thu, 24 Dec 2026 20:59:33 +0000
X-MC-Unique: zg_XjrOzMa6vw-bO1Ngahg-1
X-Mimecast-MFC-AGG-ID: zg_XjrOzMa6vw-bO1Ngahg_1798145972
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9249fad1d57so50020726d6.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 12:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798145972; x=1798750772; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=smRVnkSwXl9wauwyvVL8Z6kscw4gnDL4/AbVNXT20WU=;
 b=ijvhHyxQVSH/p8GfuGhrAkooZuvvD6yaK8nJ1gCUu9ysUvt/Q6jqIQyi8t1XZFCD+J
 hc9N8B7hW9CU8JUb1sMa5FTjva0DaL4brvTsFf9x3QTUyq+Vl2XEfc4zsOl+IEpduHzC
 tW2+u6dtgdgcL0d0Xmh6wWK80pgcC6g60JzvZ3t/BOZ4LA1Lrzvfh9sM2OLxHpSU/DjT
 sOM+n4NHFnLGl8mh4zFUEiEZMQk7bF7IlkXTwXDIOxf0v9otXd0a+ILih8mIYCq+9wOa
 GmhEDCTRp27MQNU/H4ZjBhYxbfJ2z7GxdYT6X0e6n/3uNSLWOPt2TzIojeEGoIq+Trx6
 g04Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798145972; x=1798750772;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=smRVnkSwXl9wauwyvVL8Z6kscw4gnDL4/AbVNXT20WU=;
 b=D/2yORaramISrbgYBqDfi/uhz7nC3tZdkAY7sPOsisCtkwkWDQh02JgoN9bDX/qS/6
 yETkhQhq25SrvdE4+spQX80WDbASD+he2/N+i0IiYk4GqHFbJpNu3uhntC8Tm09AyKmZ
 904rMn7uBbLut2OXVwaAog6VbHdKZMpy1ozLCwgpOanmSpieodZqlbbRBA7jgrgz7Xoz
 4i1wn1dW2VPxipm0p6DclTuN9Gtxf0YZgyKcp8viLhJR2JWiQu+6Da+FNUlQfKX/ymlB
 05uOpJ7DKylD3ujBhU9E7mmpeKC73z9WkeIQwbBRdjyc2z1awIEE8Q8tbwnHmVVOYmi/
 fijw==
X-Gm-Message-State: AB4q+uF5m7ytaKYF4EsKU6cq6axHoR3PM+p1rhisl7RadVeX2+03Fme2
 0Woe/pbY09G3TLb3vZBnPM79jYUz8f0FAqqoZ/SVUtBt/GyqcuDfM8DbuFgCylU/kX9WTj3BvMI
 pr8sc8F4PEHc+FxylfUtVR1/sVY6Uai7/ecwJHA9h0F/y3XHX0BKd6+y+
X-Gm-Gg: AZFdTZcF7e2hdkNRQHLf66nJNExk6mZSzAYvDk2BO2s/wb9Pk9HW7wDzLSNP1pOj9KG
 iFWg5j/9qZpkgmU5PQqMWBCYgEqSxx+pEd0uYXbD0YNW5ong5L3gP72sZZnBRMP9qSX6jfJF/nx
 ndk9D880dGDT3MeHyFQPCK5SLuRZJPT92bJ1uooxEQryn8MdAzoQXeUCW9EaicrO9ukmRmLuXKB
 f+kFF4IXPXSITfBJMPz1DxL7KvjGBUkyrXvELxaFmagPp3/KWHaOUjZ9wzYxAr5UODuHPMkCJrf
 ss1iwwk98rjCFDn3nLCBOFnKp4m6JbiJ3QCvU8MYJpuShMvqtj/FHZLo+QFnZlfQMxD5kmZATqn
 hSbdtyeDgoKVUsJckdNc7NQyTeJSLJd+FhPpW+iAkWrWBlOUJ41obohk=
X-Received: by 2002:a05:6214:8488:10b0:921:7815:2632 with SMTP id
 6a1803df08f44-9249fe99fb9mr127753616d6.57.1798145972411; 
 Thu, 24 Dec 2026 12:59:32 -0800 (PST)
X-Received: by 2002:a05:6214:8488:10b0:921:7815:2632 with SMTP id
 6a1803df08f44-9249fe99fb9mr127753366d6.57.1798145971914; 
 Thu, 24 Dec 2026 12:59:31 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15f56sm145079006d6.10.2026.12.24.12.59.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 12:59:30 -0800 (PST)
Date: Thu, 24 Dec 2026 15:59:29 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: qemu-devel@nongnu.org, david@kernel.org, imammedo@redhat.com,
 maciej.szmigiero@oracle.com, farosas@suse.de, mark.kanda@oracle.com,
 bchaney@akamai.com, pierrick.bouvier@oss.qualcomm.com,
 alex@shazbot.org, clg@redhat.com, yi.l.liu@intel.com,
 eric.auger@redhat.com, zhenzhong.duan@intel.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, armbru@redhat.com,
 eblake@redhat.com
Subject: Re: [PATCH 08/21] migration/cpr-luo: track LUO fds
Message-ID: <ay2HsQ_q_M0VSka8@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <20261012235727.398133-9-dongli.zhang@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261012235727.398133-9-dongli.zhang@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 12, 2026 at 11:56:04PM +0000, Dongli Zhang wrote:
> Track whether saved CPR file descriptors can be used for LUO. Currently,
> only RAMBlock fds (RAM or device/firmware related memory) are used for LUO.
> 
> To find the locations to mark a CprFd as LUO, I simply searched for all
> direct and indirect callers of cpr_save_fd(). Most of them are for VFIO
> and can be ignored.
> 
> Another option is to introduce additional argument to existing
> cpr_save_fd(). Just add additional function for simplicity.
> 
> Signed-off-by: Dongli Zhang <dongli.zhang@oracle.com>
> ---
>  backends/hostmem-memfd.c | 1 +
>  backends/hostmem-shm.c   | 1 +
>  include/migration/cpr.h  | 2 ++
>  migration/cpr.c          | 8 ++++++++
>  system/physmem.c         | 1 +
>  5 files changed, 13 insertions(+)
> 
> diff --git a/backends/hostmem-memfd.c b/backends/hostmem-memfd.c
> index 666593ff6c..c47bb09ba2 100644
> --- a/backends/hostmem-memfd.c
> +++ b/backends/hostmem-memfd.c
> @@ -85,6 +85,7 @@ memfd_backend_memory_alloc(HostMemoryBackend *backend, Error **errp)
>          return false;
>      }
>      cpr_save_fd(name, 0, fd);
> +    cpr_mark_fd_luo(name, 0);

I'm not sure why do we need this.

I'm expecting when cpr-luo enabled, cpr_save_fd() should fail on vfio fds,
then it should also fail all things upper.

Maybe what we should do is to start capture errors?  E.g. looks like you're
on an older tree at least this path error is captured starting from
de8002534892.

>  
>  have_fd:
>      backend->aligned = true;
> diff --git a/backends/hostmem-shm.c b/backends/hostmem-shm.c
> index 4766db6aad..77ec329f70 100644
> --- a/backends/hostmem-shm.c
> +++ b/backends/hostmem-shm.c
> @@ -49,6 +49,7 @@ shm_backend_memory_alloc(HostMemoryBackend *backend, Error **errp)
>          return false;
>      }
>      cpr_save_fd(backend_name, 0, fd);
> +    cpr_mark_fd_luo(backend_name, 0);
>  
>  have_fd:
>      /* Let's do the same as memory-backend-ram,share=on would do. */
> diff --git a/include/migration/cpr.h b/include/migration/cpr.h
> index 5f30df7ec8..425f6ee956 100644
> --- a/include/migration/cpr.h
> +++ b/include/migration/cpr.h
> @@ -23,6 +23,7 @@ typedef struct CprFd {
>      unsigned int namelen;
>      int id;
>      int fd;
> +    bool luo;
>      QLIST_ENTRY(CprFd) next;
>  } CprFd;
>  
> @@ -37,6 +38,7 @@ typedef struct CprState {
>  extern CprState cpr_state;
>  
>  void cpr_save_fd(const char *name, int id, int fd);
> +void cpr_mark_fd_luo(const char *name, int id);
>  void cpr_delete_fd(const char *name, int id);
>  int cpr_find_fd(const char *name, int id);
>  void cpr_resave_fd(const char *name, int id, int fd);
> diff --git a/migration/cpr.c b/migration/cpr.c
> index 33ac74c1f3..9b6b85cedd 100644
> --- a/migration/cpr.c
> +++ b/migration/cpr.c
> @@ -141,6 +141,14 @@ static CprFd *find_fd(const char *name, int id)
>      return g_hash_table_lookup(get_cpr_fds_hash(), &key);
>  }
>  
> +void cpr_mark_fd_luo(const char *name, int id)
> +{
> +    CprFd *elem = find_fd(name, id);
> +
> +    g_assert(elem);
> +    elem->luo = true;
> +}
> +
>  void cpr_delete_fd(const char *name, int id)
>  {
>      CprFd key = {
> diff --git a/system/physmem.c b/system/physmem.c
> index db3dda563d..263acb5727 100644
> --- a/system/physmem.c
> +++ b/system/physmem.c
> @@ -2458,6 +2458,7 @@ static int qemu_ram_get_shared_fd(const char *name, bool *reused, Error **errp)
>  
>      if (fd >= 0) {
>          cpr_save_fd(name, 0, fd);
> +        cpr_mark_fd_luo(name, 0);
>      }
>      *reused = false;
>      return fd;
> -- 
> 2.43.5
> 

-- 
Peter Xu

