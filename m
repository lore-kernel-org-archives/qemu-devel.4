Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A774606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ApKs1W2I;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k6QoO/+O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg25X-0006Mn-G4; Tue, 22 Dec 2026 10:47:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg25T-0006Lv-4s
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:47:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg25R-0001Q6-Gs
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:47:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797954456;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ITMBOj939d/4ZM2QyAYkcYMCooi7D6d9qHLulsYgCBU=;
 b=ApKs1W2IS0JxvZpJ5d16G4sgn8xkqVj3AEh1Lk4GQcD6+dCjhDgRHo/6VGelA9HhFHAxPR
 TuQfhWufIAiBx+aYGzC0dcY8r6wSdqC9OEbUCPcKtVzolt5tuw+faDpo1Czt4aivvZG7OJ
 dQfBvSNa7vg+ZmGjACpfb/6QOw5x8wk=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-PWlt_eIMN8ql6DuB_XelDw-1; Tue, 22 Dec 2026 15:47:34 +0000
X-MC-Unique: PWlt_eIMN8ql6DuB_XelDw-1
X-Mimecast-MFC-AGG-ID: PWlt_eIMN8ql6DuB_XelDw_1797954454
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5608e3fc383so8781671cf.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 07:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797954454; x=1798559254; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ITMBOj939d/4ZM2QyAYkcYMCooi7D6d9qHLulsYgCBU=;
 b=k6QoO/+ONDqNv2tMbI84pkMnAhdCnhNfeJaOz/hBmCM4iaAGRwPWdYUr1E8wI2zct1
 GalsocyUkvQkwWuPrsojvs9S/Sa98Eauip6blfrRwoUrOVJqZUaZ5EQj07p3EbL500jk
 TUDPA6x2qbPKw6hxWk3F4cLdu5BG/uaiARBmcU9Nwhyy2lhM2oQjlS1RQBcivTmQ8xP7
 LBn5uymwlDPx1gdZ0TLpCJzW2pYJy5dt8SA6CSlpUZQXfEe/prIihiP2yYGvCWZav237
 uPYtKHnHYmrayfpKWjGtnAla1dVP5Q1iPjFO+4YRuSQ/8iIZ3k1HLFZzQLxGMV/GgyT1
 //Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797954454; x=1798559254;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ITMBOj939d/4ZM2QyAYkcYMCooi7D6d9qHLulsYgCBU=;
 b=q6608pUfOrHx3YX2pslfeGmXIQmnDb7qK7XTEI/7cYaFqrnncLOemF52v4JDx3DsqQ
 L28VjlAkR3mYUsBMo84L9agNZdtgo4AGDl1FcQolwxtmsRLJlvZZm+WZ5Pc6Q9NXG4b8
 yMdCxGR62lRvmg1+9gR0dHoPyAFj9ijEzy9hKmqsMzl5GQIXZuU3hVW4p8ukuu1yplIy
 I3qk3NgQ5aQLLyyrx0vk/EJpBArqTkCeTQNPLUJAjidFzXerJzrliFZUSHXUr3C6RABM
 ubF8+CzDYptg+LrqKtsCkJ7M/8+pmrfZ4hMHCQo0SiMRQA/M+1Gy6KsJMMs7TiamQvKm
 l+DA==
X-Gm-Message-State: AB4q+uEUbvE2Swz1uqf71qVWiCqMDadwZVu9cpQwmyq8HE/jSZx3L6P3
 B2etQeo+2bGLHPdr4Vvc3mFoklIo4NrYSF5wEAXvn62MlwBDf9DYnhoyNIqTut0PTlt3DDTrYjs
 IrbfXoJ+SGzMLmW9J9aziOFl+8msNW+Vw/oA1g7bdWnoTijTmOn77NCrr
X-Gm-Gg: AZFdTZfEd8dFJkmbD56YHnKw37oe8BSl66MpwVojags2w3oPVjMXpKbPTaXFn/DracM
 1mHpD6teTchQlf0MA623wjmVt3vYaoFxXg3mpmVPixDW1mlDv40DgxjckG6YGIRawaJfWTh1kZq
 EWHJWnFAALjD1bAQb+dRmL1QCOQxWt2rVD1+cGnuY4fKxt84QPbZE3RxHVHVm/rdDxmvTw3o3sK
 7Ap7p56kUhtEk+fE+Cu1nhV8lrcrV3eYtzYMr9PnvErA3WSjfrYaXD4RHCdYEGHlW+62VWhSGtx
 5/WGTUuwbVgU3/ViVdr9b/eERE0X0XW2zmkSgsJ6UKOslfcey8cQKCEOcCTt7dhssWmNHjutGlB
 6MGw7Csvj9MXMIGUbYnlesOcPV+HGL7b9azFNPwtF00G78c1a1sIMMng=
X-Received: by 2002:a05:622a:a58c:b0:560:7f31:907f with SMTP id
 d75a77b69052e-5608f478662mr47968321cf.31.1797954453719; 
 Tue, 22 Dec 2026 07:47:33 -0800 (PST)
X-Received: by 2002:a05:622a:a58c:b0:560:7f31:907f with SMTP id
 d75a77b69052e-5608f478662mr47967641cf.31.1797954453108; 
 Tue, 22 Dec 2026 07:47:33 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5607c9d6cf5sm62099021cf.18.2026.12.22.07.47.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:47:32 -0800 (PST)
Date: Tue, 22 Dec 2026 10:47:31 -0500
From: Peter Xu <peterx@redhat.com>
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH 3/5] tests/qtest/migration: Move guest workload code into
 bootfile.c
Message-ID: <ayqbk3uzkfmgEPul@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126214704.3108327-1-farosas@suse.de>
 <20261126214704.3108327-4-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126214704.3108327-4-farosas@suse.de>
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

On Thu, Nov 26, 2026 at 06:47:02PM -0300, Fabiano Rosas wrote:
> Move all the code related to the guest workload into bootfile.c in
> preparation for adding a second type of workload.
> 
> Move to bootfile.c:
> 
> - start|end_address variables, used to iterate over the guest
>   pages. Set them at bootfile_create() since they don't need to
>   change.
> 
> - check_guests_ram function, used to check for memory
>   corruption. Merge it with the adjacent code in migrate_end. Give it
>   a migrate_ prefix now that it will be exported.
> 
> - migrate_prepare|wait_for_dirty_mem, the logic for monitoring guest
>   memory dirtying. Move along the defines for the magic marker.
> 
> - the memory size and boot drive options. Change the bootfile_get()
>   API to pass the options already assembled instead of passing only
>   the bootpath.
> 
> Signed-off-by: Fabiano Rosas <farosas@suse.de>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

