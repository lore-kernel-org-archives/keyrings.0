Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693444;
	b=xRD86UUd4bi0zy/TB9uJhF63zOUmt+vDGtExmM5sHkQiBZ7FYmlyojW1KYUJCap17Xyv
	 qabUoooe3JgD7vhnKVn+1bc4yf1hbmoSLfj8Ing6CSo2/SV2OOnhqxSOb6CaD9ltaSsw6
	 6i9+IkBXGq4OsJnmqgJYkPn/PcR+G+01xihtfwmHlptJr1TVyV3qw/U4OKHAdCTWM3UiT
	 iRhllhlHCgz4N7w7YeB6v9mYOx92HOFevcjSqUNAEPLjxCYJbe9oeD6lCXZrSlZpY4Nox
	 nYtv84xZiPgZHZa4HO+Q1DcftgnEQeaUSxLqlv+jU1w81qR6fk/XSe0ziMXrhziu85A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5orEL+HTUx+vlnzRb/lPMGalqsdfP/s/NZVf886LOCM=;
	b=3AFmM6v+r7lO2Cnv9xfrwPhRcWol+fBqu8M0l0BgM1Ochdk+/6TRyhrNQVlJzfDQOWjx
	 my8YsCUpxOadVPQtpRs2rOU9EqtKaxz/9rOnVDCMRmbd7d9ci8EeBCbvGl6D9/pUBRZeb
	 Wvc+itIJaZJf3EKpxp3QwdUttP1qW68eZeuss6V1uJpx+Zc0hnO8AxBZHo+OPPb3cQVSU
	 1h7p7ZMzogsrUfrzMfPzIufQQIfpkAynr2YfU2TAXsQzavxm5CwSHepjPGGHhE0mIGtNC
	 DB/sSa1LjdQ0wjVB+OB1Up4ApA+GU6fbIXMbcBEe/TA8a4mt5rZ7m+DR0MjEH3fZ5UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRhiYh7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C464606A32F;
	Sat, 19 Dec 2026 15:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRhiYh7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD311F000DD;
	Sat, 19 Dec 2026 15:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693444;
	bh=5orEL+HTUx+vlnzRb/lPMGalqsdfP/s/NZVf886LOCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZRhiYh7pop65SPprFzoE9SuvqsGwTwER8TSpTENAa3vLvYkZXM/AMoaguwhnURuZI
	 XKU8mQECd3S6FgGVCVhysPgAa7IfIm8F1BhuhB90fiXrhG9yqm0UjbklDnDoedfXbN
	 SH54H1F1vD3GCeD/olKz/PFBh7iU82RRQuAe8kLyysiis7a0XOqRxPvMhB6Peluvrw
	 iXQOroSZcFNsRuGjJEWzRRyZEZ2W4klOHFHH7wxIoCXaId9UDwvHWovuPw3MHpRDy3
	 NoQFEcgIUXcp7i2W24RrOAsC4PLidBPPnkA/ip7z7AK4vMkDyOkOTNNEZS0uCdgK4O
	 6fwWt2j6bM2Hg==
Message-ID: <sashiko-outbox-279588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 13/15] selftests: test the seals of open files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-b4-ofd-seals-v3-13-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-13-93593b025d9b@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:17:21 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] selftests/ofd_seals: map_files_still_opens() tests unsealed
  VMA file
- [Low] selftests/ofd_seals: stale flags.c comment contradicts
  fcntl_sealed()
- [Low] selftests/ofd_seals: flags.c skips on any child signal, skips
  F_GETFL check
- [Low] selftests/ofd_seals: unchecked ptsname() NULL and errno clobber
  in ioctl.c
- [Low] selftests/ofd_seals: wrong Alpha and MIPS fallback syscall
  numbers in meta.c
- [Low] selftests/ofd_seals: leaked /tmp files on ASSERT failure in
  setup and seals.c
- [Low] selftests/ofd_seals: seal() leaks reopened fd copy when dup3()
  fails
- [Low] selftests/ofd_seals: ofd_seals_required() breaks CLI and masks
  setup errors
- [Low] selftests/ofd_seals: seals.c assumes euid 0 implies
  CAP_SYS_ADMIN
- [Low] selftests/ofd_seals: a_new_program_may_not_add_a_seal() fails on
  noexec /tmp
- [Low] selftests/ofd_seals: seals.c leaks /tmp temp file on exec error
  paths
- [Low] selftests/ofd_seals: x86_64-only CONFIG_IA32_EMULATION in
  generic config
--

commit c568bfe7bd948925fe50b5d3336529a7a14cebd4
Author: Josef Bacik <josef@bacik.io>

selftests: test the seals of open files

This commit adds the ofd_seals kselftest suite covering F_OFD_ADD_SEALS,
F_OFD_GET_SEALS, and the enforcement of F_OFD_SEAL_REOPEN,
F_OFD_SEAL_FLAGS, F_OFD_SEAL_META, and F_OFD_SEAL_IOCTL.

> diff --git a/tools/testing/selftests/ofd_seals/config b/tools/testing/sel=
ftests/ofd_seals/config
> new file mode 100644
> index 0000000000000..95ac7ad95de5d
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/config
> @@ -0,0 +1,13 @@
> +CONFIG_AF_KCM=3Dy
> +CONFIG_DNOTIFY=3Dy
> +CONFIG_FHANDLE=3Dy
> +CONFIG_FILE_LOCKING=3Dy
> +CONFIG_IA32_EMULATION=3Dy

[Severity: Low]
Should CONFIG_IA32_EMULATION=3Dy live in a separate config.x86_64 fragment
instead of the generic config file?

IA32_EMULATION depends on X86_64, so merging this fragment directly with
scripts/kconfig/merge_config.sh on non-x86_64 architectures warns that
CONFIG_IA32_EMULATION is missing from the final .config and fails under
strict mode (-s).  Top-level kselftest-merge already picks up
config.$(UTS_MACHINE) alongside config.

> diff --git a/tools/testing/selftests/ofd_seals/flags.c b/tools/testing/se=
lftests/ofd_seals/flags.c
> new file mode 100644
> index 0000000000000..da33c6fe3f38f
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/flags.c

[ ... ]

> +/*
> + * Taking a lease, a delegation or a dnotify watch turns O_ASYNC on or m=
akes
> + * the caller the owner of a file that has none, so the seal refuses it.=
 Giving
> + * one up is let through: whoever breaks a lease waits for that.
> + */

[Severity: Low]
Is the comment about giving up a lease, delegation, or dnotify watch still
accurate?

In fs/fcntl.c:fcntl_sealed(), F_NOTIFY, F_SETLEASE, and F_SETDELEG are
refused unconditionally on sealed files without checking arg for F_UNLCK
or 0, so releasing one returns EPERM rather than being let through.

[ ... ]

> +TEST_F(flags, the_32_bit_entry_points)
> +{
> +	int fl =3D fcntl(self->fd, F_GETFL);
> +	int status;
> +	pid_t child;
> +
> +	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
> +	child =3D fork();

[ ... ]

> +	ASSERT_EQ(child, waitpid(child, &status, 0));
> +	if (WIFSIGNALED(status))
> +		SKIP(return, "no 32-bit system calls here (signal %d)",
> +		     WTERMSIG(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));
> +}

[Severity: Low]
Can this mask crashes in the child as a SKIP instead of a test failure?

Any fatal signal during the compat fcntl/ioctl checks (such as SIGSEGV
from dereferencing arg) hits WIFSIGNALED(status) and reports SKIP.
Probing 32-bit syscall support first with int80_works() from
ofd_seals_test.h, like ioctl.c and seals.c do, would let real crashes
fail.

Also, fl from fcntl(self->fd, F_GETFL) is used in bitwise operations
without checking ASSERT_LE(0, fl).

> diff --git a/tools/testing/selftests/ofd_seals/ioctl.c b/tools/testing/se=
lftests/ofd_seals/ioctl.c
> new file mode 100644
> index 0000000000000..c807310a3ade0
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/ioctl.c

[ ... ]

> +FIXTURE_SETUP(regular)
> +{
> +	strcpy(self->path, "/tmp/ofd_seals_ioctl.XXXXXX");
> +	self->fd =3D mkstemp(self->path);
> +	ASSERT_LE(0, self->fd);
> +	ASSERT_EQ(5, write(self->fd, "hello", 5));
> +	ASSERT_EQ(0, lseek(self->fd, 0, SEEK_SET));
> +}

[Severity: Low]
Does an ASSERT failure here leave the temporary file behind in /tmp?

kselftest_harness.h skips FIXTURE_TEARDOWN whenever FIXTURE_SETUP fails an
ASSERT, so a write() or lseek() failure leaks self->path on disk.

The same leak happens in FIXTURE_SETUP(meta) in meta.c and
FIXTURE_SETUP(reopen) in reopen.c if open() or write() fails after
mkdtemp(), as well as in standalone seals.c tests
(openat2_seals_what_it_opens and
every_seal_leaves_the_plain_use_of_a_file) if an ASSERT fails before
unlink(path).

[ ... ]

> +	slave =3D open(ptsname(master), O_RDWR | O_NOCTTY);
> +	if (slave < 0)
> +		SKIP(return, "cannot open %s: %s", ptsname(master),
> +		     strerror(errno));

[Severity: Low]
Can ptsname(master) return NULL here or clobber errno before strerror()?

If ptsname(master) fails and returns NULL, open() fails with EFAULT and
SKIP() passes NULL for %s to snprintf(), which is undefined behavior and
crashes on musl.  Even when the first call succeeds and open() fails,
calling ptsname(master) a second time in the same argument list as
strerror(errno) can overwrite errno.  Saving const char *name =3D
ptsname(master), checking for NULL, and reusing name avoids both.

> diff --git a/tools/testing/selftests/ofd_seals/meta.c b/tools/testing/sel=
ftests/ofd_seals/meta.c
> new file mode 100644
> index 0000000000000..fd4e0bc7cbb86
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/meta.c

[ ... ]

> +#ifndef __NR_fchmodat2
> +#define __NR_fchmodat2		452
> +#endif
> +#ifndef __NR_setxattrat
> +#define __NR_setxattrat		463
> +#define __NR_removexattrat	466
> +#endif
> +#ifndef __NR_file_getattr
> +#define __NR_file_getattr	468
> +#define __NR_file_setattr	469
> +#endif

[Severity: Low]
Are these fallback syscall numbers valid on Alpha and MIPS?

When built against older headers without these definitions, Alpha uses
562, 573, 576, 578, and 579 (while 452, 463, 466, 468, and 469 are
mknodat, pselect6, set_robust_list, splice, and sync_file_range), so the
tests would invoke unrelated syscalls.  MIPS also adds a 4000/5000/6000
ABI base offset depending on _MIPS_SIM, like filesystems/wrappers.h
handles.

> diff --git a/tools/testing/selftests/ofd_seals/ofd_seals_test.h b/tools/t=
esting/selftests/ofd_seals/ofd_seals_test.h
> new file mode 100644
> index 0000000000000..9002497ebdcc2
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/ofd_seals_test.h

[ ... ]

> +/* Skip all tests if the kernel does not have the seals. */
> +static void __attribute__((constructor)) ofd_seals_required(void)
> +{
> +	int fd =3D open("/dev/null", O_RDWR | O_CLOEXEC);
> +	int ret =3D fcntl(fd, F_OFD_GET_SEALS);
> +
> +	close(fd);
> +	if (ret >=3D 0)
> +		return;
> +	ksft_print_header();
> +	ksft_exit_skip("The kernel does not have F_OFD_GET_SEALS\n");
> +}

[Severity: Low]
Does running this check in a constructor break harness options like -l and
-h on kernels without F_OFD_GET_SEALS?

Because ofd_seals_required() calls ksft_exit_skip() before main() runs,
test_harness_argv_check() never gets a chance to handle -l or -h.

Also, open("/dev/null", ...) is not checked for failure (passing -1 to
fcntl() and close()) and fcntl() errors other than EINVAL (such as an LSM
EPERM/EACCES denial) are misreported as a missing kernel feature.

[ ... ]

> +	copy =3D syscall(__NR_openat2, fd, "", &how, sizeof(how));
> +	if (copy < 0)
> +		return -1;
> +	flags =3D fcntl(fd, F_GETFD);
> +	if (dup3(copy, fd, flags & FD_CLOEXEC ? O_CLOEXEC : 0) !=3D fd)
> +		return -1;
> +	close(copy);

[Severity: Low]
Does seal() leak the reopened descriptor copy when dup3() fails?

Saving errno, closing copy, and restoring errno before returning -1 avoids
the leak while keeping dup3()'s error code intact.

> diff --git a/tools/testing/selftests/ofd_seals/reopen.c b/tools/testing/s=
elftests/ofd_seals/reopen.c
> new file mode 100644
> index 0000000000000..70b9d235be9a2
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/reopen.c

[ ... ]

> +	map =3D mmap(NULL, page, PROT_READ, MAP_SHARED, self->fd, 0);
> +	ASSERT_NE(MAP_FAILED, map);
> +	snprintf(p, sizeof(p), "/proc/self/map_files/%lx-%lx",
> +		 (unsigned long)map, (unsigned long)map + page);
> +	if (try_open(p, O_RDONLY))
> +		SKIP(return, "map_files does not open here");
> +
> +	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
> +	fd =3D open(p, O_RDONLY);

[Severity: Medium]
Does map_files_still_opens() actually test a sealed open file description?

Because self->fd is a regular file, ofd_seals_in_place() returns false and
seal() reopens self->fd via openat2() into a new sealed struct file and
replaces the descriptor with dup3().  The VMA created by mmap() before
seal() still pins the original unsealed struct file in vma->vm_file, so
open(p, O_RDONLY) resolves the old unsealed file via map_files_get_link()
and would still pass even if the kernel rejected F_OFD_SEAL_REOPEN there.

Unmapping the pre-seal mapping and calling mmap() on self->fd after seal()
would test the sealed open file description.

> diff --git a/tools/testing/selftests/ofd_seals/seals.c b/tools/testing/se=
lftests/ofd_seals/seals.c
> new file mode 100644
> index 0000000000000..1a41ca2ee63e0
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/seals.c

[ ... ]

> +	/* Root has the capability over the user namespace of that opener. */
> +	if (!geteuid()) {
> +		EXPECT_EQ(0, seal(theirs, F_OFD_SEAL_META));
> +	} else {
> +		EXPECT_EQ(-1, seal(theirs, F_OFD_SEAL_META));
> +		EXPECT_EQ(EPERM, errno);
> +	}

[ ... ]

> +/* Gives up CAP_SYS_ADMIN and nothing else. */
> +static int drop_sys_admin(void)
> +{
> +	struct __user_cap_header_struct head =3D {
> +		.version =3D _LINUX_CAPABILITY_VERSION_3,
> +	};
> +	struct __user_cap_data_struct caps[_LINUX_CAPABILITY_U32S_3];
> +
> +	if (syscall(SYS_capget, &head, caps))
> +		return -1;
> +	caps[CAP_TO_INDEX(CAP_SYS_ADMIN)].effective &=3D ~CAP_TO_MASK(CAP_SYS_A=
DMIN);
> +	caps[CAP_TO_INDEX(CAP_SYS_ADMIN)].permitted &=3D ~CAP_TO_MASK(CAP_SYS_A=
DMIN);
> +	return syscall(SYS_capset, &head, caps);
> +}

[ ... ]

> +TEST(who_dropped_privileges_may_not_add_a_seal)
> +{
> +	int ret;
> +
> +	if (geteuid())
> +		SKIP(return, "there is nothing to drop");
> +	ret =3D seal_after(drop_sys_admin);
> +	EXPECT_EQ(0, ret);

[Severity: Low]
Can these tests fail instead of skipping when euid 0 and CAP_SYS_ADMIN
diverge (for example in a container running as uid 0 without
CAP_SYS_ADMIN)?

ofd_seals_may_add() checks cap_permitted and ns_capable(CAP_SYS_ADMIN)
rather than euid 0.  In drop_sys_admin(), clearing CAP_SYS_ADMIN when it
was not in permitted succeeds as a no-op, so seal() unexpectedly succeeds
and fails the test; in addition, who_dropped_privileges_may_not_add_a_seal
does not treat exit status 77 from seal_after(drop_sys_admin) as a SKIP.

Similarly, who_may_add_a_seal() branches on !geteuid() instead of checking
CAP_SYS_ADMIN via capget().

[ ... ]

> +		/* This fails late, once the new credentials are there. */
> +		rubbish =3D mkstemp(path);
> +		if (rubbish < 0 || write(rubbish, "rubbish\n", 8) !=3D 8 ||
> +		    fchmod(rubbish, 0700) || close(rubbish))
> +			_exit(12);
> +		execl(path, path, NULL);
> +		if (errno !=3D ENOEXEC || unlink(path))
> +			_exit(13);

[Severity: Low]
Will a_new_program_may_not_add_a_seal() fail instead of skipping when /tmp
is mounted noexec?

On a noexec /tmp, execl(path, path, NULL) fails with EACCES rather than
ENOEXEC, causing the child to exit 13 and fail the test instead of
skipping with an explanatory reason.

[Severity: Low]
Does this error path leak the temporary file created by mkstemp(path) in
/tmp?

If write(), fchmod(), or close() fails after mkstemp(), the child exits 12
without unlinking path.  Likewise, short-circuit evaluation of
errno !=3D ENOEXEC || unlink(path) skips unlink(path) whenever execl() fails
with anything other than ENOEXEC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D13
