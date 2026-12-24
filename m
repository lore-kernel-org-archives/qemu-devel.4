Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A52B606A33B
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cdG9GwT3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qM35TOfb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgqSv-0007hD-9E; Thu, 24 Dec 2026 16:35:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqSk-0007gp-SS
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:35:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqSd-0000KJ-Mh
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:34:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798148094;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LcQWdWqkUvS037lbjUAEqVhWih5DTEo9pfbKTRMmMYw=;
 b=cdG9GwT3fHmvbGvlrNvsphFQzyqxwzTxwKlEL/vshsJtIggPAiHDrEFoOpGWNIprDeqdlq
 njgfKafv1EyXeUybWCqJjBkErTuWIB7gaxl7lrA5UaHVIXjIG9eLlD7/zbqqCBp7m70RAN
 cZqyhLxdGAg+32ELCs3s+vGZTe0hzxk=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-464-pMue38SsOeqz_RjI4kJxxw-1; Thu, 24 Dec 2026 21:34:52 +0000
X-MC-Unique: pMue38SsOeqz_RjI4kJxxw-1
X-Mimecast-MFC-AGG-ID: pMue38SsOeqz_RjI4kJxxw_1798148092
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9545d18b186so843694685a.2
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798148092; x=1798752892; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LcQWdWqkUvS037lbjUAEqVhWih5DTEo9pfbKTRMmMYw=;
 b=qM35TOfbhA8Wud3SUFzNVIf2SF5m/IcgwucqEWQ8Ciim2MP6YrvPhE5zP+Af8LAq6Z
 lDuyJZv44idyuF8XwD9INcrHCuC0nLZKtND/6Rj3VXLa3EzQhQsFua7g4PBwulZDYgXq
 687HBWnHm4rW0aqkL18ePFJq85s9Hi4EXMMnkrtvlr0F1UGE7YYG+yEMLYivjXSrCB8m
 IVBIbBQFvk7aXl0L4PLpkUv6mqtTEjtEECfZrAXM3X37upCotqltH+ZW948j8TkRlR58
 5f2QnXKaRvfyWmMu+QpSpDgcPb24btsKcneV1OQTLDo3+ES97ugpyyiZgwPJ7LtZMoZL
 N8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798148092; x=1798752892;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LcQWdWqkUvS037lbjUAEqVhWih5DTEo9pfbKTRMmMYw=;
 b=e9kiDnQmfBbcXWt0rzKQ93JeMjJLiwms3Bu+OI4j3rwUw5VkjicPTJagxL+szB4Qdy
 EyCPRAIFM7Hjygv7+N41uaC6XjMeiLMIDmIETmEuMtZrzzIfghx2d4Zdydq7E4zghzwp
 lfxhS52ZjlRX6SD1n4KselTcr3Sn+2XwCA8DJb3eiVxonvGYUlLQOZ55hC6sU6Aluj0K
 WgX3M/niHYnIF1fNcFdev+tg5Ou5pX4StLLtoE/Kxw70STMSy9atrKOeXDvq6/mYazSs
 X/AoF2D6Z0TBeNQmLPHsr53/OCacOK8J9WNP1T/l0Q7VzZVs25H1TteDplvFXm86g1iT
 ZM4A==
X-Gm-Message-State: AB4q+uGbGLjv13zmysZv7F632eeNLFdiDTKCky7WvXjBQwe5iqF5GlqW
 1Z20DUcTJNYjD8LtsWoYnh7GsAGzuP6YKjy+9qC9tPjU208t5+FcYlkacsfQFvLhzgGEqWwCBC3
 GwnTNE8KDavdIEbTCm2sQUj3CkZjf7Ws4CC8ELTkv4Gxi8YMSg9p9881F
X-Gm-Gg: AZFdTZfws3n5pLGn3Qy356rwk/KoHvBfIPDQeYCjNsyNpzxWO3kwnZjN8f96SUrA75o
 RMjgD9hlZgXI6DJgGbK5O2PQTwFf9rHsVe+PonqADSsd8cgzTfVjvMxjYJ54x1Qwd6pyzxBoODN
 tf42sYO5G7SCIbXQ0xYpAOOHsUlvnaI/zVklaWUSGoHKeqN7GAG3868jBeFa2dkQTPGz1g+WLMB
 roRGBwRhsjYgYm9JCa8Oe5bPs/clU361ITYHgVHOMKt2tGCuucRzh3SARcVUQ8EqxGbLNYTJSdv
 Z6810Uo2G2DOugAl8aWvoo31kP4DgUoriX9RBca1G7yRc4q+adr5+vi0PRxunnPofR6qXyIRgj2
 ybpitgs+SEWnFu4+/h9EIOnKbQdoJ/OCcF+BGdobzwMIXt4bQttdc7Hs=
X-Received: by 2002:a05:620a:294c:b0:952:77e1:1d8a with SMTP id
 af79cd13be357-9562c003dbdmr1775671385a.78.1798148092146; 
 Thu, 24 Dec 2026 13:34:52 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:952:77e1:1d8a with SMTP id
 af79cd13be357-9562c003dbdmr1775668185a.78.1798148091637; 
 Thu, 24 Dec 2026 13:34:51 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-953c0e2c424sm1105274385a.17.2026.12.24.13.34.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:34:51 -0800 (PST)
Date: Thu, 24 Dec 2026 16:34:49 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: qemu-devel@nongnu.org, david@kernel.org, imammedo@redhat.com,
 maciej.szmigiero@oracle.com, farosas@suse.de, mark.kanda@oracle.com,
 bchaney@akamai.com, pierrick.bouvier@oss.qualcomm.com,
 alex@shazbot.org, clg@redhat.com, yi.l.liu@intel.com,
 eric.auger@redhat.com, zhenzhong.duan@intel.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, armbru@redhat.com,
 eblake@redhat.com
Subject: Re: [PATCH 05/21] migration/cpr-luo: require a non-null machine UUID
Message-ID: <ay2P-QP2H-Klq6JL@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <20261012235727.398133-6-dongli.zhang@oracle.com>
 <ay2GNCoUHLuFEUyq@zhexu-thinkpadt14gen5.rmtcaon.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ay2GNCoUHLuFEUyq@zhexu-thinkpadt14gen5.rmtcaon.csb>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 03:53:08PM -0500, Peter Xu wrote:
> On Mon, Oct 12, 2026 at 11:56:01PM +0000, Dongli Zhang wrote:
> > As we are going to use the QEMU machine UUID to identify a LUO session,
> > reject cpr-luo when the machine UUID is not explicitly set or is the nil
> > UUID.
> > 
> > Validate this when cpr-luo mode is selected and also immediately before
> > starting migration.
> > 
> > (qemu) migrate_set_parameter mode cpr-luo
> > Error: cpr-luo requires a non-null machine UUID
> > 
> > So far, this commit has no effect because migrate_mode_is_cpr() does not
> > include cpr-luo. Add cpr-luo to migrate_mode_is_cpr() in a later commit,
> > when cpr-luo is fully supported.
> > 
> > Signed-off-by: Dongli Zhang <dongli.zhang@oracle.com>
> > ---
> > There is a duplicate check for cpr-exec mode. I may remove it and send the
> > change as an independent patchset.
> > 
> >  include/system/system.h | 2 ++
> >  migration/migration.c   | 6 ++++++
> >  migration/options.c     | 6 ++++++
> >  system/globals.c        | 5 +++++
> >  4 files changed, 19 insertions(+)
> > 
> > diff --git a/include/system/system.h b/include/system/system.h
> > index 03a2d0e900..bd3fd24cbc 100644
> > --- a/include/system/system.h
> > +++ b/include/system/system.h
> > @@ -13,6 +13,8 @@ extern const char *qemu_name;
> >  extern QemuUUID qemu_uuid;
> >  extern bool qemu_uuid_set;
> >  
> > +bool qemu_machine_uuid_is_set(void);
> > +
> >  const char *qemu_get_vm_name(void);
> >  
> >  /* Exit notifiers will run with BQL held. */
> > diff --git a/migration/migration.c b/migration/migration.c
> > index fab7949fe1..6a51f212ca 100644
> > --- a/migration/migration.c
> > +++ b/migration/migration.c
> > @@ -2090,6 +2090,12 @@ static bool migrate_prepare(MigrationState *s, bool resume, Error **errp)
> >              error_setg(errp, "Parameter 'cpr-exec-command' required for cpr-exec");
> >              return false;
> >          }
> > +
> > +        if (migrate_mode() == MIG_MODE_CPR_LUO &&
> > +            !qemu_machine_uuid_is_set()) {
> > +            error_setg(errp, "cpr-luo requires a non-null machine UUID");
> > +            return false;
> > +        }
> 
> Firstly, if below check works (UUID is never dynamically set), then this
> one is redundant and dead code, needs removal on its own.
> 
> The other more general question is, is it a good idea to build the session
> id based on guest uuid.  I believe guest uuid is visible to the guest, it
> means the guest can see some global resource of the host...
> 
> If we make this session ID explicitly set by QMP migration parameter it
> might be easier, then remove dependency of qemu uuid altogether.

Just a follow up comment: please see the other replies, I think migration
parameter won't work for cpr.. but a new transport would.

-- 
Peter Xu

